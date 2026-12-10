#!/usr/bin/env python3
"""Download a poster from TMDB for every movie in movies.json that has no image in Assets yet."""
import json
import os
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent / "TonightsPick"
MOVIES = ROOT / "Resources" / "movies.json"
ASSETS = ROOT / "Assets.xcassets"
TOKEN = os.environ["TMDB_TOKEN"]


def get(url, headers={}):
    request = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(request) as response:
        return response.read()


def poster_path(title, year):
    query = urllib.parse.urlencode({"query": title, "year": year})
    data = get(f"https://api.themoviedb.org/3/search/movie?{query}",
               {"Authorization": f"Bearer {TOKEN}"})
    results = json.loads(data)["results"]
    return results[0]["poster_path"] if results else None


for movie in json.loads(MOVIES.read_text()):
    name = movie["poster"]
    folder = ASSETS / f"{name}.imageset"
    if folder.exists():
        print(f"skip  {name} (already in Assets)")
        continue

    path = poster_path(movie["title"], movie["year"])
    if path is None:
        print(f"MISS  {movie['title']} – not found on TMDB")
        continue

    folder.mkdir()
    (folder / f"{name}.jpg").write_bytes(get(f"https://image.tmdb.org/t/p/w500{path}"))
    (folder / "Contents.json").write_text(json.dumps({
        "images": [{"filename": f"{name}.jpg", "idiom": "universal"}],
        "info": {"author": "xcode", "version": 1},
    }, indent=2))
    print(f"ok    {name}")