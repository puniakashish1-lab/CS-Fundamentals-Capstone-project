#!/usr/bin/env python3
# Author: YOUR NAME
"""Fetch a GitHub profile with the REST API and print key fields."""
import json, sys, urllib.request

user = sys.argv[1] if len(sys.argv) > 1 else "YOUR_USERNAME"
with urllib.request.urlopen(f"https://api.github.com/users/{user}") as r:
    data = json.load(r)
    print("HTTP status:", r.status)
for k in ("name", "public_repos", "followers", "created_at"):
    print(f"{k}: {data.get(k)}")
