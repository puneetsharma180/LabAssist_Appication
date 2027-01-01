# LabAssist — Equipment Fault Desk (v2.0.0)

Static HTML, CSS and JavaScript application with simulated tickets. No server-side database, npm install or Docker is required. Local storage is browser-specific and not a shared fault register. Node.js 20+ and Python 3 are recommended.

## Run locally (Windows CMD or PowerShell)
From this extracted folder:
```bat
py -m http.server 8000 --bind 127.0.0.1 --directory site
```
If py is unavailable use python; on Linux/macOS use python3. Open http://localhost:8000/. Ctrl+C stops server. Do not double-click index.html because the release JSON may fail under file://.

Open a second terminal at the same folder:
```bat
node --test tests/tickets.test.js
curl.exe -f http://localhost:8000/health.json
curl.exe -f http://localhost:8000/version.json
```
On Linux/macOS use curl.

## V2 Features and Expected Results

Release version: 2.0.0

Dashboard metrics:
- Total Tickets
- Open Tickets
- Resolved Tickets
- Open High Priority
- Visible Tickets

Filters:
- Category: All, Computers, Electrical, Network
- Priority: All priorities, High, Medium, Low
- Search by title, location or ticket ID
- Category, priority and search filters work together.

Initial demo values:
- Total: 6
- Open: 4
- Resolved: 2
- Open High Priority: 2
- Visible Tickets: 6

High priority filter shows 3 tickets.
Network + High + Wi-Fi returns L103 and 1 visible ticket.

Creating a High priority Computers ticket at Lab B creates L107:
- After creation: 7 total, 5 open, 2 resolved, 3 open high.
- After resolving: 7 total, 4 open, 3 resolved, 2 open high.
- After reopening: 7 total, 5 open, 2 resolved, 3 open high.

Refresh preserves browser-local data. Reset restores the original six tickets and clears filters.

Ten automated tests pass, covering ticket creation, validation, filtering, priority calculations and status changes.

Health JSON is a static reachability marker, not a server-side health check.

## GitHub Actions workflow inputs
Only site/ contents are deployable; tests and README stay in the repo. Stage site/ and stamp version.json with release version and unique build/commit ID, archive with index.html at root, calculate SHA-256 and publish GitHub Actions artifact. Use the exact ZIP through deployment and rollback. Students build their Terraform AzureRM configuration with remote Azure Blob state, GitHub Actions workflow, setup, deployment and SRE scripts. No credentials are included. V2 priority filtering, dashboard metrics and automated tests are implemented in release 2.0.0.
