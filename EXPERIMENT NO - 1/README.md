# Experiment No. 1 — Linux Commands and File System Navigation

## Aim

Practice Linux navigation, file operations, system commands, searching, sorting, redirection and pipes.

## Run

Open this folder in Ubuntu, Linux or Google Cloud Shell and run

```bash
bash practical1.sh 2>&1 | tee output.txt
```

The script creates a fresh temporary directory, prints commands and results, and retains the lab files there. The command above saves the terminal output to output.txt in this folder. Install man-db and ncal on Ubuntu if man or cal is missing. The who command can show no users in cloud environments. The script uses a small example history.

## Commands

| Commands | Purpose |
| --- | --- |
| man, pwd, ls, cd | Read manuals and navigate |
| mkdir, rmdir, touch, cp, mv, rm | Manage files and directories |
| cat, more, head, tail | View files |
| date, cal, who, whoami, echo, clear, history | System and shell information |
| wc, sort, grep, find | Count, sort and search |

The script also demonstrates >, >> and pipes.

## Result

Basic Linux commands and text processing are demonstrated by practical1.sh.
