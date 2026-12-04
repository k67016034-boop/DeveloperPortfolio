# DeveloperPortfolio — Beginner Developer Ecosystem Portfolio

[![Live Portfolio](https://img.shields.io/badge/GitHub%20Pages-Live%20Site-22d3ee?style=flat-square&logo=github)](https://k67016034-boop.github.io/DeveloperPortfolio)
[![GitHub Profile](https://img.shields.io/badge/GitHub-k67016034--boop-6366f1?style=flat-square&logo=github)](https://github.com/k67016034-boop)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Kartik%20Kumar-0a66c2?style=flat-square&logo=linkedin)](https://www.linkedin.com/in/kartik-kumar-50a9013a7)

> **CSE103 — CS Fundamentals & Career Pathways Lab | Semester 1 Capstone Project (100 Marks)**

| Detail | Information |
| :--- | :--- |
| **Student Name** | Kartik Kumar |
| **Roll Number** | `2601060014` |
| **Programme & Batch** | BCA (AI & Data Science) — Batch 2026–2029 (Section C) |
| **University** | K.R. Mangalam University, Gurugram, Haryana |
| **Course** | CSE103 — CS Fundamentals & Career Pathways Lab (`2026–27`) |
| **Instructor / Coordinator** | Dr Mamta / Ankita Gupta |
| **Live Portfolio Website** | [https://k67016034-boop.github.io/DeveloperPortfolio](https://k67016034-boop.github.io/DeveloperPortfolio) |
| **GitHub Profile** | [https://github.com/k67016034-boop](https://github.com/k67016034-boop) |
| **LinkedIn Profile** | [https://www.linkedin.com/in/kartik-kumar-50a9013a7](https://www.linkedin.com/in/kartik-kumar-50a9013a7) |

---

## Overview

`DeveloperPortfolio` is my public Semester 1 capstone portfolio demonstrating practical skills acquired across all four CSE103 lab units: Unix/Linux system exploration and binary representation, Bash shell scripting and backup automation, Git/GitHub workflows with live REST API interaction, Markdown technical documentation, a one-page technical resume, complete GitHub and LinkedIn profiles, a personalised 6-semester learning roadmap, and a live GitHub Pages website.

---

## Repository Structure

```text
DeveloperPortfolio/
├── Linux/
│   ├── system_profile.md        # Q1 (CO1) — Hardware table & manual binary conversions
│   └── commands_output.txt      # Q1 (CO1) — Saved terminal outputs (ls, ps, df, memory)
├── ShellScripts/
│   ├── sysinfo.sh               # Q2 (CO2) — Executable system information reporter
│   ├── sysinfo_output.txt       # Q2 (CO2) — Captured output of ./ShellScripts/sysinfo.sh
│   └── backup.sh                # Q2 (CO2) — Executable timestamped folder backup script
├── API/
│   ├── github_profile.json      # Q3 (CO3) — Raw GitHub Users API response
│   ├── sample_posts.json        # Q3 (CO3) — Raw JSONPlaceholder /posts response (100 items)
│   ├── fetch_api.py             # Q3 (CO3) — Python stdlib API fetcher & status-code verifier
│   └── api_summary.md           # Q3 (CO3) — REST API overview, HTTP 200/404 & jq breakdown
├── Portfolio/
│   ├── resume.pdf               # Q4 (CO4) — One-page technical resume with clickable links
│   └── learning_roadmap.md      # Q4 (CO4) — 6-semester roadmap & target certification
├── Screenshots/
│   ├── backup_demo.png          # Backup script test run, archive listing & log output
│   ├── github_profile.png       # GitHub profile page screenshot (bio, README, pinned repo)
│   └── linkedin_profile.png     # LinkedIn profile page screenshot (headline, education, project)
├── .gitignore                   # Ignores __pycache__/, *.pyc, .env, .DS_Store, logs/archives
├── index.html                   # Q4D (CO4) — Responsive GitHub Pages portfolio website
└── README.md                    # Root project overview and documentation
```

---

## Capstone Sections

### 1. Question 1 — Linux Commands & System Documentation (`Linux/` · CO1 · 25 Marks)
- **[`Linux/system_profile.md`](Linux/system_profile.md):** Two-column (`Component` | `Specification`) workstation hardware table (CPU model & cores, total/available RAM, NVMe SSD size & type, OS & kernel version), Linux & macOS command equivalents, manual step-by-step conversion of `75₁₀ → 1001011₂`, positional weight conversion of `110101₂ → 53₁₀`, and explanation of why computers use binary internally.
- **[`Linux/commands_output.txt`](Linux/commands_output.txt):** Real captured terminal outputs of `ls -la ~`, `ps aux | head -10`, `df -h`, and memory usage (`free -h` with macOS `vm_stat`/`sysctl` equivalent table).

### 2. Question 2 — Shell Scripting & Automation (`ShellScripts/` · CO2 · 25 Marks)
- **[`ShellScripts/sysinfo.sh`](ShellScripts/sysinfo.sh) (`chmod +x`):** Cross-platform Bash script (supports Linux `lscpu`/`free` and macOS `sysctl`/`vm_stat`) that prints a header with name, roll number, and live `date`, CPU model & core count, total/used/available memory, top 3 CPU-consuming processes, and footer `Report generated successfully.`. Output saved in **[`ShellScripts/sysinfo_output.txt`](ShellScripts/sysinfo_output.txt)**.
- **[`ShellScripts/backup.sh`](ShellScripts/backup.sh) (`chmod +x`):** Validates missing arguments (`Usage: ./backup.sh <folder>`) and non-existent paths, builds a compressed timestamped archive at `~/DeveloperPortfolio_Backups/backup_YYYY-MM-DD_HH-MM-SS.tar.gz`, prints archive name & size, and appends a structured log entry to `~/DeveloperPortfolio_Backups/backup.log`.

### 3. Question 3 — GitHub Repository & API Interaction (`API/` · CO3 · 25 Marks)
- **GitHub Quality:** Public repository named `DeveloperPortfolio`, root [`.gitignore`](.gitignore) covering `__pycache__/`, `*.pyc`, `.env`, and `.DS_Store`, incremental history with **Conventional Commits** (`chore:`, `docs:`, `feat:`, `data:`), and full root documentation.
- **API Deliverables:**
  - **[`API/github_profile.json`](API/github_profile.json):** Live response from `https://api.github.com/users/k67016034-boop` (`HTTP 200`).
  - **[`API/sample_posts.json`](API/sample_posts.json):** Live response from `https://jsonplaceholder.typicode.com/posts` (`HTTP 200`, `100` posts).
  - **[`API/api_summary.md`](API/api_summary.md):** Explanation of REST APIs, verified `200 OK` and `404 Not Found` HTTP status codes, and part-by-part breakdown of the `jq` projection filter.
  - **[`API/fetch_api.py`](API/fetch_api.py):** Executable Python 3 helper using only the standard library (`urllib.request`, `json`) to refresh both JSON files and verify `200`/`404` status handling.

### 4. Question 4 — Developer Portfolio & Career Roadmap (`Portfolio/` & `index.html` · CO4 · 25 Marks)
- **[`Portfolio/resume.pdf`](Portfolio/resume.pdf):** Crisp, single-page technical resume with clickable GitHub, LinkedIn, and Portfolio links, education, skills, and project highlights including `DeveloperPortfolio`, `delhi-aqi-ml-pipeline`, and `cse103-lab-LAB3`.
- **[`Portfolio/learning_roadmap.md`](Portfolio/learning_roadmap.md):** Semester 1 review, Semester 2 core CS plan (DSA, SQL, Web basics), **NPTEL Python Certification** target before the end of Semester 2, and Semester 3–6 **Full-Stack Development** specialisation track.
- **GitHub & LinkedIn Profiles:** Complete profiles showcasing K.R. Mangalam University, core technical skills, pinned `DeveloperPortfolio`, and custom profile README ([`k67016034-boop`](https://github.com/k67016034-boop/k67016034-boop)).
- **[`index.html`](index.html) (GitHub Pages):** Self-contained, responsive portfolio website with dark/light mode toggle hosted at **[https://k67016034-boop.github.io/DeveloperPortfolio](https://k67016034-boop.github.io/DeveloperPortfolio)**.

---

## Screenshots

### Backup Script Execution (`ShellScripts/backup.sh`)
![Backup script execution showing argument validation, error check, successful tar.gz archive creation, and backup.log entry](Screenshots/backup_demo.png)

### GitHub Profile
![Kartik Kumar GitHub profile with bio, profile README skills table, and pinned DeveloperPortfolio repository](Screenshots/github_profile.png)

### LinkedIn Profile
![Kartik Kumar LinkedIn profile with headline, K.R. Mangalam University education, and DeveloperPortfolio project](Screenshots/linkedin_profile.png)

---

## Quick Verification Commands (Live Evaluation)

```bash
# 1. Inspect incremental Conventional Commit history
git log --oneline

# 2. Run system information report script
./ShellScripts/sysinfo.sh

# 3. Test backup script (usage check + live backup)
./ShellScripts/backup.sh
./ShellScripts/backup.sh "$(pwd)"
cat ~/DeveloperPortfolio_Backups/backup.log

# 4. Inspect saved API responses with jq
cat API/github_profile.json | jq '{name:.name, repos:.public_repos, followers:.followers, joined:.created_at}'
cat API/sample_posts.json | jq length

# 5. Run optional Python API verification script
python3 API/fetch_api.py k67016034-boop
```

---

## Connect

- **GitHub:** [https://github.com/k67016034-boop](https://github.com/k67016034-boop)
- **LinkedIn:** [https://www.linkedin.com/in/kartik-kumar-50a9013a7](https://www.linkedin.com/in/kartik-kumar-50a9013a7)
- **Portfolio Website:** [https://k67016034-boop.github.io/DeveloperPortfolio](https://k67016034-boop.github.io/DeveloperPortfolio)
- **Email:** `2601060014@krmu.edu.in`
