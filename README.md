# gitshell

Small interactive PowerShell wrapper to run common `git` operations from the project folder.

Run:

```powershell
powershell -ExecutionPolicy Bypass -File .\gitshell.ps1
```

Basic commands inside gitshell:

- `init` — initialize repo
- `status` — show `git status`
- `add <path>` — stage files
- `commit` — prompts for commit message
- `push` / `pull` — sync with remote
- `branch` — list branches
- `checkout <name>` — switch/create branch
- `log` — recent commits
- `run <git args>` — run arbitrary git args
- `exit` — quit

Notes:

- Requires Git installed and on `PATH`.
- Run from the repository root for expected behavior.
