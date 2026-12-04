# API Interaction Summary

## What is a REST API?
A REST API is a web interface that enables clients and servers to exchange data over HTTP using standard methods (such as GET and POST) and structured formats like JSON. Each endpoint targets a resource URL and remains stateless so clients and servers stay decoupled.

## HTTP Status Codes Observed
- **200 (OK):** The request succeeded and the server returned the requested data (for example, fetching a valid GitHub user profile or sample posts).
- **404 (Not Found):** The requested endpoint or resource could not be found on the server.

## jq Filter Explained
Filter used: `cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'`
- `{ ... }` constructs a new JSON object with custom keys.
- `name:.name` extracts `.name` from the JSON response and maps it to `name`.
- `repos:.public_repos` extracts `.public_repos` and maps it to `repos`.
- `followers:.followers` extracts `.followers` and maps it to `followers`.
- `joined:.created_at` extracts `.created_at` (account creation timestamp) and maps it to `joined`.
