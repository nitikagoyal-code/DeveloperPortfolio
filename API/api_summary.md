# API Interaction Summary

## 1. What is a REST API?

A REST API (Representational State Transfer Application Programming Interface) allows different software applications to communicate over the internet using HTTP. It allows clients to request data from servers and receive responses, commonly in JSON format.

## 2. HTTP Status Codes

- **200 OK:** The request was successful, and the server returned the requested data.
- **404 Not Found:** The requested resource or URL could not be found on the server.

## 3. jq Filter Used

Command:

```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}' API/github_profile.json
```

Explanation:

- `jq` processes JSON data from the command line.
- `name:.name` extracts the GitHub user's name.
- `repos:.public_repos` extracts the number of public repositories.
- `followers:.followers` extracts the follower count.
- `joined:.created_at` extracts the account creation date.
- Curly braces create a new JSON object with the selected fields.

## 4. API Endpoints Used

1. GitHub API: `https://api.github.com/users/nitikagoyal-code`
2. JSONPlaceholder API: `https://jsonplaceholder.typicode.com/posts`

The GitHub API returned profile information, while JSONPlaceholder returned 100 sample posts.
