# ClassTracker

> **Not live yet (2026-12-23).** The site has been offline since 2026-12-23, when its hosting was paused until 2027-01-22. A move to another server is prepared on the branch `feat/leave-vercel` but **not live**. This branch: don't merge, deploy or start other work on it without asking the owner. The plan is in the owner's private `NYHA-Management` repository.

A shared class calendar. The admin manages subjects and accounts; users enroll in subjects and see meetings, tasks, and exams for those subjects on a monthly calendar. Users the admin has allowed can also add entries. The admin can also post announcements that appear for everyone until they close them.

Built with Python + Flask. Runs in a Docker container.

## Run locally (Windows PowerShell)

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
.\.venv\Scripts\python.exe -m flask --app app run --debug
```

Then open http://127.0.0.1:5000.

## Run tests

```powershell
.\.venv\Scripts\python.exe -m pytest
```
