#!/usr/bin/env python3
"""Measure Twice watcher: runs whitelisted verification commands when an agent drops a request file.

For agents that can write files but cannot run commands (cloud agents, sandboxes, locked-down
machines). Start it in the project root and leave it running:

    python tools/watcher/measure_twice_watch.py            # project = current folder
    python tools/watcher/measure_twice_watch.py path/to/project

Protocol (all paths under <project>/.measure-twice/):
    requests/run.request   agent writes one line: "<id> <kind>"
    requests/status.json   watcher writes {id, kind, state, steps, log, ...}; state = running|done|failed|rejected
    requests/heartbeat.txt watcher refreshes it every poll
    logs/<id>.log          full output of the run
    watch.json             the ONLY commands that can ever run: {"kinds": {"check": ["npm test", ...]}}

The request content is never executed. Only the kind name is used to pick a list from watch.json.
Standard library only; Python 3.8+.
"""
import datetime
import json
import os
import pathlib
import re
import subprocess
import sys
import time

NAME_RE = re.compile(r"^[A-Za-z0-9_-]{1,40}$")


def now() -> str:
    return datetime.datetime.now().astimezone().isoformat(timespec="seconds")


def main() -> None:
    root = pathlib.Path(sys.argv[1] if len(sys.argv) > 1 else ".").resolve()
    base = root / ".measure-twice"
    req_dir, log_dir = base / "requests", base / "logs"
    cfg = json.loads((base / "watch.json").read_text(encoding="utf-8"))
    kinds = cfg["kinds"]
    timeout = int(cfg.get("timeoutSeconds", 1800))
    poll = float(cfg.get("pollSeconds", 2))
    stop_on_failure = bool(cfg.get("stopOnFailure", True))
    default_kind = cfg.get("defaultKind", "check")
    req_dir.mkdir(parents=True, exist_ok=True)
    log_dir.mkdir(parents=True, exist_ok=True)
    request, status_file = req_dir / "run.request", req_dir / "status.json"

    def write_status(**data) -> None:
        tmp = status_file.with_suffix(".tmp")
        tmp.write_text(json.dumps(data, ensure_ascii=False), encoding="utf-8")
        os.replace(tmp, status_file)

    def run(req_id: str, kind: str) -> str:
        log = log_dir / f"{req_id}.log"
        rel = log.relative_to(root).as_posix()
        started = now()
        steps = []
        write_status(id=req_id, kind=kind, state="running", startedAt=started, log=rel)
        with log.open("w", encoding="utf-8") as out:
            for cmd in kinds[kind]:
                out.write(f"$ {cmd}\n")
                out.flush()
                try:
                    code = subprocess.run(cmd, shell=True, cwd=root, stdout=out,
                                          stderr=subprocess.STDOUT, timeout=timeout).returncode
                except subprocess.TimeoutExpired:
                    code = 124
                    out.write("\n[measure-twice] timed out\n")
                out.write(f"\n[measure-twice] exit {code}\n")
                out.flush()
                steps.append({"cmd": cmd, "exit": code})
                if code != 0 and stop_on_failure:
                    break
        ok = len(steps) == len(kinds[kind]) and all(s["exit"] == 0 for s in steps)
        state = "done" if ok else "failed"
        write_status(id=req_id, kind=kind, state=state, startedAt=started,
                     finishedAt=now(), steps=steps, log=rel)
        return state

    print(f"Measure Twice watcher on {root}\nKinds: {', '.join(kinds)}\nLeave this window open. Ctrl+C to stop.")
    while True:
        (req_dir / "heartbeat.txt").write_text(now(), encoding="utf-8")
        if request.exists():
            line = request.read_text(encoding="utf-8-sig").strip()
            request.unlink(missing_ok=True)
            parts = line.split()
            req_id = parts[0] if parts else ""
            kind = parts[1] if len(parts) > 1 else default_kind
            if not NAME_RE.match(req_id) or not NAME_RE.match(kind) or kind not in kinds:
                write_status(id=req_id[:40], kind=kind[:40], state="rejected", finishedAt=now(),
                             reason="invalid id or unknown kind")
                print(f"[{now()}] rejected: {line[:80]!r}")
            else:
                print(f"[{now()}] {req_id} {kind} ...", flush=True)
                print(f"[{now()}] {req_id} -> {run(req_id, kind)}")
        time.sleep(poll)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
