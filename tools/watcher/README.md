# Verification watcher

Some agents can edit files but cannot run commands: cloud agents (for example Amazon Quick), browser-based assistants, sandboxes, or company laptops where the agent's shell is blocked. The watcher closes that gap without giving the agent a shell.

```
agent ──writes──▶ .measure-twice/requests/run.request   "pin-t03-1 check"
watcher ──runs──▶ only the commands listed for "check" in .measure-twice/watch.json
watcher ──writes─▶ .measure-twice/requests/status.json   {"id":"pin-t03-1","state":"done",...}
                   .measure-twice/logs/pin-t03-1.log
agent ──reads───▶ status.json, then the log
```

## Set up
1. Copy `watch.example.json` to `<project>/.measure-twice/watch.json` and list your commands per kind.
2. Start one watcher in the project root and leave the window open:
   - any OS with Python 3.8+: `python tools/watcher/measure_twice_watch.py`
   - Windows without Python: `powershell -NoProfile -ExecutionPolicy Bypass -File tools\watcher\measure-twice-watch.ps1`
3. In `.measure-twice/config.md` set `adapter: request-file`.
4. Add to `.gitignore`: `.measure-twice/requests/` and `.measure-twice/logs/`.


> **Windows:** start the watcher with `tools\watcher\run-watcher.cmd <project folder>`. It runs the script text directly, so PowerShell's execution policy and the "downloaded from the internet" prompt (which a hidden or unattended window can never answer) do not block it. `selftest.cmd` works the same way.

## Self-test
Windows: double-click `tools\watcher\selftest.cmd` (add `-Python` when running `selftest.ps1` directly to test the Python watcher). It starts a watcher on a temporary project, checks that a whitelisted kind runs, a failing step stops the run, and that bad ids and unknown kinds are rejected, then cleans up.

## Safety
- The request text is never executed. Only the kind name is used, and only kinds in `watch.json` run.
- Ids and kinds must match `^[A-Za-z0-9_-]{1,40}$`; anything else is rejected.
- `watch.json` is written by you, not the agent. Keep it out of the agent's writable scope if your host allows that, or review changes to it.
- The watcher prints whatever your commands print. Don't make commands that echo secrets.
