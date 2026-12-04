#!/usr/bin/env python3
"""
Script Name : fetch_api.py
Author      : Kartik Kumar
Roll Number : 2601060014
Course      : CSE103 — CS Fundamentals & Career Pathways Lab (Section C)
Description : Fetches real JSON data from the GitHub Users REST API and
              JSONPlaceholder Posts API using Python's standard library,
              saves responses to the API/ folder, and prints key summaries
              along with observed HTTP status codes (200 and 404).
Usage       : python3 API/fetch_api.py [github_username]
"""

from __future__ import annotations

import json
import sys
import urllib.error
import urllib.request
from pathlib import Path

API_DIR = Path(__file__).resolve().parent
USER_AGENT = "CSE103-DeveloperPortfolio/1.0"


def fetch_json(url: str) -> tuple[int, object | None]:
    """Perform an HTTP GET request and return (status_code, parsed_json)."""
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    try:
        with urllib.request.urlopen(req, timeout=15) as resp:
            status = resp.status
            body = resp.read().decode("utf-8")
            return status, json.loads(body)
    except urllib.error.HTTPError as exc:
        return exc.code, None


def main() -> None:
    username = sys.argv[1] if len(sys.argv) > 1 else "k67016034-boop"

    # 1. GitHub User Profile API
    gh_url = f"https://api.github.com/users/{username}"
    gh_status, gh_data = fetch_json(gh_url)
    print(f"[GET] {gh_url} -> HTTP {gh_status}")
    if gh_status == 200 and isinstance(gh_data, dict):
        gh_out = API_DIR / "github_profile.json"
        gh_out.write_text(json.dumps(gh_data, indent=2) + "\n", encoding="utf-8")
        summary = {
            "name": gh_data.get("name"),
            "repos": gh_data.get("public_repos"),
            "followers": gh_data.get("followers"),
            "joined": gh_data.get("created_at"),
        }
        print("  Extracted summary:", json.dumps(summary, indent=2))

    # 2. JSONPlaceholder Posts API
    posts_url = "https://jsonplaceholder.typicode.com/posts"
    posts_status, posts_data = fetch_json(posts_url)
    print(f"\n[GET] {posts_url} -> HTTP {posts_status}")
    if posts_status == 200 and isinstance(posts_data, list):
        posts_out = API_DIR / "sample_posts.json"
        posts_out.write_text(json.dumps(posts_data, indent=2) + "\n", encoding="utf-8")
        print(f"  Total posts fetched: {len(posts_data)}")
        print(f"  First post title   : {posts_data[0].get('title')}")

    # 3. Verify 404 Not Found handling on an invalid resource
    bad_url = "https://api.github.com/users/this-user-definitely-does-not-exist-cse103-999999"
    bad_status, _ = fetch_json(bad_url)
    print(f"\n[GET] {bad_url} -> HTTP {bad_status} (expected 404 Not Found)")


if __name__ == "__main__":
    main()
