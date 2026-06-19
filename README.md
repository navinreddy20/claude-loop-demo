# /loop Demo Project (macOS)

A minimal project for recording the **"Make Claude Code Babysit Your PR | /loop and Scheduled Tasks"** video on macOS.

This gives Claude something real to watch during the `/loop` demos:
a fake build that writes to `build.log`, and a Python test suite with one
deliberately failing test.

---

## Project structure

```
loop-demo/
├── .claude/
│   └── loop.md              # custom routine for bare /loop (Part F)
├── scripts/
│   └── fake-build.sh        # simulated long-running build (bash)
├── src/
│   └── calculator.py        # simple real source code
├── tests/
│   └── test_calculator.py   # 5 tests; one fails on purpose
└── README.md
```

---

## One-time setup before recording

You need TWO terminals in VS Code:
  Terminal → New Terminal, then click the split icon (or press Cmd+\).
  Terminal 1 = Claude Code runs here
  Terminal 2 = the fake build runs here

In Terminal 1, prepare (note: macOS uses python3, not python):

```bash
python3 --version
pip3 install pytest
claude --version          # must be 2.1.72 or higher
```

Make the build script executable (one time):

```bash
chmod +x scripts/fake-build.sh
```

Then start Claude Code:

```bash
claude
```

---

## DEMO 1 — Fixed interval (watch a build) — Part D

In Terminal 2, start the fake build:

```bash
./scripts/fake-build.sh
```

This writes progress to `build.log` over about 2.5 minutes, ending in
`BUILD SUCCEEDED`.

In Terminal 1 (inside Claude), start the loop:

```
/loop 1m check if the build finished by looking at build.log, and tell me the moment it succeeds or fails
```

Claude checks every minute, reports the latest step, and tells you when it
sees `BUILD SUCCEEDED`. Press Esc to stop the loop.

> To demo a FAILURE instead: ./scripts/fake-build.sh --fail

---

## DEMO 2 — Dynamic interval (let Claude choose) — Part E

In Terminal 2, restart the build so there is fresh activity:

```bash
./scripts/fake-build.sh
```

In Terminal 1 (inside Claude), no interval this time:

```
/loop check whether the build in build.log has finished and report the status
```

Claude chooses the delay each time and prints the reason.

---

## DEMO 3 — The loop.md routine (bare /loop) — Part F

Show the file on camera (open it in VS Code, or):

```bash
cat .claude/loop.md
```

In Terminal 2, start a fresh build:

```bash
./scripts/fake-build.sh
```

In Terminal 1 (inside Claude), bare loop with interval:

```
/loop 1m
```

Because loop.md exists, Claude runs YOUR routine instead of the built-in
maintenance prompt. Press Esc to stop.

---

## DEMO 4 — One-time reminder + task management — Part G

```
in 2 minutes, remind me to check the build log
```

```
what scheduled tasks do I have?
```

```
cancel the reminder about the build log
```

---

## OPTIONAL — Test watching

```
/loop 1m run the tests with python3 -m pytest tests/ -v and tell me if they pass or fail
```

test_divide_by_zero fails on purpose. Ask Claude to fix it, then watch the
next iteration report all tests passing.

---

## Reset between takes

```bash
rm -f build.log
```

The build script recreates it fresh each run.

---

## Faster build for tighter takes

The build takes ~2.5 minutes. To halve it, open scripts/fake-build.sh and
change each `sleep 30` to `sleep 15` (build becomes ~75 seconds)..
