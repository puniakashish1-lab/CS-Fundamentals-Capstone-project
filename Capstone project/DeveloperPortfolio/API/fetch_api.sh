#!/bin/bash
# Author: YOUR NAME
# Usage: ./API/fetch_api.sh <github-username>
cd "$(dirname "$0")" || exit 1
U="${1:-YOUR_USERNAME}"
curl -s -w "\nHTTP status: %{http_code}\n" -o github_profile.json "https://api.github.com/users/$U" | tee -a status_codes.txt
cat github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
curl -s https://jsonplaceholder.typicode.com/posts > sample_posts.json
cat sample_posts.json | jq length
echo "404 demo:"; curl -s -o /dev/null -w "HTTP status: %{http_code}\n" "https://api.github.com/users/this-user-does-not-exist-xyz-98765" | tee -a status_codes.txt
python3 fetch_user.py "$U"
