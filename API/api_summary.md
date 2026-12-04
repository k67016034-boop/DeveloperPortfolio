# REST API Interaction Summary

- **Student Name:** Kartik Kumar
- **Roll Number:** 2601060014
- **Course:** CSE103 — CS Fundamentals & Career Pathways Lab (Section C)
- **GitHub Username:** `k67016034-boop`
- **Date Verified:** December 4, 2026

---

## 1. What Is a REST API?

A **REST API** (Representational State Transfer Application Programming Interface) is a web-based interface that lets different software applications exchange data over standard HTTP methods such as `GET`, `POST`, `PUT`, and `DELETE`. Each piece of data is exposed as a uniquely addressed resource URL (for example, `https://api.github.com/users/k67016034-boop`), and servers return structured representations—most commonly JSON—without storing client session state between requests. This stateless, uniform design makes REST APIs easy to inspect from the terminal (`curl`, `jq`), test, and integrate into applications written in any language.

---

## 2. HTTP Status Codes Observed

All status codes below were verified live using `curl -sS -o /dev/null -w "%{http_code}\n" <url>`:

| Status Code | Meaning | Test Endpoint | What Happened |
| :---: | :--- | :--- | :--- |
| **`200 OK`** | The request succeeded and the server returned the requested resource in the response body. | `https://api.github.com/users/k67016034-boop` | Returned Kartik's public GitHub user profile JSON (saved to [`github_profile.json`](./github_profile.json)). |
| **`200 OK`** | The request succeeded and returned the full collection of resources. | `https://jsonplaceholder.typicode.com/posts` | Returned a JSON array of `100` sample posts (saved to [`sample_posts.json`](./sample_posts.json)). |
| **`404 Not Found`** | The server was reachable, but no resource exists at the requested URL (or the ID/username is invalid). | `https://api.github.com/users/nonexistent-user-cse103-check-987654` and `https://jsonplaceholder.typicode.com/posts/99999` | Returned HTTP `404`, indicating the requested user or post does not exist. |

---

## 3. Commands Executed & Observed Outputs

### Task B1 — Fetch GitHub Profile JSON
```bash
curl -sS https://api.github.com/users/k67016034-boop > API/github_profile.json
```

### Task B2 — Extract Key Profile Fields with `jq`
```bash
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

**Output:**
```json
{
  "name": "Kartik",
  "repos": 4,
  "followers": 0,
  "joined": "2026-07-14T05:47:00Z"
}
```

### Task B3 — Fetch JSONPlaceholder Posts & Count Elements
```bash
curl -sS https://jsonplaceholder.typicode.com/posts > API/sample_posts.json
cat API/sample_posts.json | jq length
```

**Output:**
```text
100
```

**Optional Python helper script:** [`fetch_api.py`](./fetch_api.py) automates all three checks (`200` on GitHub, `200` on JSONPlaceholder, and `404` error handling) using Python's built-in `urllib.request` and `json` modules (`python3 API/fetch_api.py`).

---

## 4. Breakdown of the `jq` Filter

Filter used:
```bash
jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
```

| Part of the Filter | Purpose / What It Does |
| :--- | :--- |
| `cat API/github_profile.json \|` | Reads the saved JSON file and pipes its text to `jq` over standard input (`stdin`). |
| `{ ... }` | **Object construction** — tells `jq` to build and output a brand-new, clean JSON object containing only the keys listed inside the braces instead of printing all 30+ raw fields. |
| `name:.name` | Creates an output key called `"name"` whose value is pulled from the input JSON's top-level `.name` field (`"Kartik"`). |
| `repos:.public_repos` | Creates a **renamed** output key `"repos"` mapped to the input's `.public_repos` numeric field (`4`). |
| `followers:.followers` | Creates an output key `"followers"` mapped to the input's `.followers` numeric field (`0`). |
| `joined:.created_at` | Creates a **renamed** output key `"joined"` mapped to the ISO-8601 `.created_at` account-creation timestamp (`"2026-07-14T05:47:00Z"`). |
| `jq length` (Task B3) | Built-in `jq` function that returns the number of elements in a JSON array (`100` posts in `sample_posts.json`). |
