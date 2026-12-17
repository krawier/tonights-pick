#!/usr/bin/env python3
"""Add a YouTube trailer key ("youtube") from TMDB to every movie in movies.json that doesn't have one yet."""
import json
import os
import urllib.parse
import urllib.request
from pathlib import Path

MOVIES = Path(__file__).resolve().parent.parent / "TonightsPick" / "Resources" / "movies.json"
TOKEN = os.environ["TMDB_TOKEN"]


def api(path, **params):
    url = f"https://api.themoviedb.org/3/{path}?{urllib.parse.urlencode(params)}"
    request = urllib.request.Request(url, headers={"Authorization": f"Bearer {TOKEN}"})
    with urllib.request.urlopen(request) as response:
        return json.loads(response.read())


def trailer_key(title, year):
    results = api("search/movie", query=title, year=year)["results"]
    if not results:
        return None
    videos = api(f"movie/{results[0]['id']}/videos")["results"]
    trailers = [v for v in videos if v["site"] == "YouTube" and v["type"] == "Trailer"]
    trailers.sort(key=lambda v: not v.get("official"))  # official ones first
    return trailers[0]["key"] if trailers else None


movies = json.loads(MOVIES.read_text())
for movie in movies:
    if "youtube" in movie:
        continue
    movie["youtube"] = trailer_key(movie["title"], movie["year"])
    print(f"{'ok  ' if movie['youtube'] else 'MISS'}  {movie['title']}")

MOVIES.write_text("[\n" + ",\n".join("  " + json.dumps(m, ensure_ascii=False) for m in movies) + "\n]\n")
print(f"with trailer: {sum(1 for m in movies if m['youtube'])} / {len(movies)}")