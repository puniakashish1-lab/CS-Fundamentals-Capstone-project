# API Summary

## What is a REST API?
A REST API is a way for programs to talk to each other over the web using ordinary HTTP requests (GET, POST, PUT, DELETE). Each piece of data, such as a user or a post, lives at its own URL, and the server replies with structured data, usually JSON, that any language or tool can read.

## HTTP status codes observed
| Code | Meaning | Where observed |
|------|---------|----------------|
| **200 OK** | The request succeeded and the server returned the data. | `https://api.github.com/users/<my-username>` and the JSONPlaceholder `/posts` call |
| **404 Not Found** | The requested resource does not exist. | `https://api.github.com/users/this-user-does-not-exist-xyz-98765` |

## jq filter used
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part | What it does |
|------|--------------|
| `cat API/github_profile.json` | Prints the saved JSON and pipes it (`\|`) into jq |
| `jq '...'` | Parses and transforms the JSON |
| `{ ... }` | Builds a new JSON object containing only chosen fields |
| `name:.name` | Creates key `name` from the input field `.name` |
| `repos:.public_repos` | Renames `public_repos` to `repos` |
| `followers:.followers` | Copies the follower count |
| `joined:.created_at` | Renames `created_at` to `joined` (account creation date) |

`cat API/sample_posts.json | jq length` returns **100**, the number of posts in the array.
