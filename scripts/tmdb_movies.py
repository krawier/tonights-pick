#!/usr/bin/env python3
"""Fill movies.json with popular TMDB movies (streamed in Poland) and download every missing poster to Assets."""
import json
import os
import re
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "TonightsPick"
MOVIES = ROOT / "Resources" / "movies.json"
ASSETS = ROOT / "Assets.xcassets"
TOKEN = os.environ["TMDB_TOKEN"]
PER_GROUP = 5  # movies per genre per decade -> up to 6 * 6 * 5 = 180

GENRES = {27: "Horror", 35: "Comedy", 18: "Drama", 878: "Sci-Fi", 14: "Fantasy", 10749: "Romance"}
DECADES = [1970, 1980, 1990, 2000, 2010, 2020]
SERVICES = {"netflix": "Netflix", "disney": "Disney+", "max": "Max",
            "prime video": "Prime", "skyshowtime": "SkyShowtime"}


def get(url):
    request = urllib.request.Request(url, headers={"Authorization": f"Bearer {TOKEN}"})
    with urllib.request.urlopen(request) as response:
        return response.read()


def api(path, **params):
    return json.loads(get(f"https://api.themoviedb.org/3/{path}?{urllib.parse.urlencode(params)}"))


def streaming(tmdb_id):
    providers = api(f"movie/{tmdb_id}/watch/providers")["results"].get("PL", {}).get("flatrate", [])
    found = {name for p in providers for key, name in SERVICES.items() if key in p["provider_name"].lower()}
    return sorted(found)


def slug(title, year):
    return re.sub(r"[^a-z0-9]+", "-", title.lower()).strip("-") + f"-{year}"


movies = json.loads(MOVIES.read_text())
known = {m["id"] for m in movies}
poster_paths = {}

# 1. Add new movies: the most voted ones for every genre and decade
for genre_id, genre in GENRES.items():
    for decade in DECADES:
        added = 0
        results = api("discover/movie", with_genres=genre_id, sort_by="vote_count.desc",
                      **{"primary_release_date.gte": f"{decade}-01-01",
                         "primary_release_date.lte": f"{decade + 9}-12-31"})["results"]
        for r in results:
            if added == PER_GROUP:
                break
            if not r.get("poster_path") or not r.get("release_date"):
                continue
            year = int(r["release_date"][:4])
            movie_id = slug(r["title"], year)
            if movie_id in known:
                continue
            services = streaming(r["id"])
            if not services:
                continue  # not on any of our 5 services in Poland
            movies.append({
                "id": movie_id,
                "title": r["title"],
                "year": year,
                "genres": [GENRES[g] for g in r["genre_ids"] if g in GENRES],
                "streaming": services,
                "poster": movie_id.replace("-", "_"),
                "trailer": None,
            })
            known.add(movie_id)
            poster_paths[movie_id] = r["poster_path"]
            added += 1
        print(f"{genre} {decade}s: +{added}")

movies.sort(key=lambda m: (m["year"], m["title"]))
MOVIES.write_text("[\n" + ",\n".join("  " + json.dumps(m, ensure_ascii=False) for m in movies) + "\n]\n")
print(f"movies.json: {len(movies)} movies")

# 2. Download every poster that is not in Assets yet
for movie in movies:
    name = movie["poster"]
    folder = ASSETS / f"{name}.imageset"
    if folder.exists():
        continue
    path = poster_paths.get(movie["id"])
    if path is None:
        results = api("search/movie", query=movie["title"], year=movie["year"])["results"]
        path = results[0]["poster_path"] if results else None
    if path is None:
        print(f"MISS  {movie['title']}")
        continue
    folder.mkdir()
    (folder / f"{name}.jpg").write_bytes(get(f"https://image.tmdb.org/t/p/w342{path}"))
    (folder / "Contents.json").write_text(json.dumps({
        "images": [{"filename": f"{name}.jpg", "idiom": "universal"}],
        "info": {"author": "xcode", "version": 1},
    }, indent=2))
    print(f"ok    {name}")