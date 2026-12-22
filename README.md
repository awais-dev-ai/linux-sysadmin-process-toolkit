# Linux System Administration & Process Management Toolkit

![C++17](https://img.shields.io/badge/C%2B%2B-17-00599C?style=for-the-badge&logo=cplusplus&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20POSIX-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Build](https://img.shields.io/badge/Build-g%2B%2B%20%7C%20Make-4E9A06?style=for-the-badge&logo=gnu&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-blue?style=for-the-badge)
![Course](https://img.shields.io/badge/CUSIT-Operating%20Systems%20(CSC--445L)-1B365D?style=for-the-badge)

A menu-driven C++ command-line application that integrates everyday **Linux system administration** tasks with **direct POSIX process-control system calls** (`fork`, `execl`, `waitpid`, `_exit`, `kill`, `stat`, `mkdir`, `chmod`).

Built as the Major Project for **Operating Systems (CSC-445L)** at **City University of Science & Information Technology (CUSIT), Peshawar**.

---

## Features Overview

| Option | Module / Feature | What It Does |
| :---: | :--- | :--- |
| `1` | **System Information** | Live username, OS/kernel, date & time, CPU model, memory usage, disk usage, and uptime via `popen()` |
| `2` | **Process Monitoring** | Lists active processes (`ps`), searches by name (`pgrep -x`), and terminates processes via `kill(pid, SIGTERM)` with PID 1 / self-protection |
| `3` | **File & Directory Management** | Sandboxed create, `mkdir`, binary copy, rename/move, delete, list (`ls -la`), and metadata inspection (`stat`) |
| `4` | **Process Creation (`fork`)** | Spawns 2 independent child processes (sum `1..100` and `6!`), prints parent/child PIDs, and synchronizes with `waitpid()` |
| `5` | **Process Execution (`exec`)** | Forks and replaces the child image with `./helper` using `execl()`, plus a failure-handling mode reporting `errno` via `perror()` |
| `6` | **Termination & Synchronization** | Demonstrates `exit(0)` / `exit(1)` status retrieval (`WEXITSTATUS`), a **Zombie** (`Z` / `<defunct>`) process, and an **Orphan** process reparented to PID 1 |
| `7` | **File Permissions** | Displays current octal permissions (`stat`), validates 3-digit octal modes (`755`, `644`, `700`), updates via `chmod()`, and explains `r`/`w`/`x` bits |
| `8` | **Advanced Features & Integration** | **Challenge #4:** Timestamped Execution Log (`toolkit.log`) • **Challenge #5:** Bitwise Permission Analyzer • **Integration Challenge:** 8-step *Student File Processing System* pipeline |
| `9` | **Exit** | Records shutdown in `toolkit.log` and exits cleanly |

---

## Architecture

```mermaid
flowchart TD
    A["./toolkit (src/main.cpp)"] --> B["Main Menu Loop\ngetValidatedInt() + logOperation()"]
    B --> C["Modules 1–3\nSystem Info, Process & File Ops"]
    B --> D["Modules 4–6\nPOSIX Process Lifecycle"]
    B --> E["Module 7 & Option 8\nPermissions, Log & Integration"]

    C --> C1["popen() / system() + stat(), mkdir(), kill()"]
    D --> D1["fork() → execl('./helper') → waitpid() → _exit()"]
    E --> E1["chmod(), bitwise S_IR*/S_IW*/S_IX*, toolkit.log"]
    D1 --> H["./helper (src/helper.cpp)"]
    E --> I["StudentRecords/ (8-step pipeline)"]
```

### Repository Structure

```text
linux-sysadmin-process-toolkit/
├── src/
│   ├── main.cpp                            # Main menu-driven toolkit (Modules 1–8)
│   └── helper.cpp                          # Target binary executed via execl()
├── docs/
│   ├── OS_Project_Report.pdf               # Final project report with flowchart & screenshots
│   └── OS_Project_Presentation_Simple.pptx # Project presentation slides
├── Makefile                                # Build, run, and clean targets
├── .gitignore                              # Excludes binaries, logs, runtime outputs & draft docs
├── LICENSE                                 # MIT License
└── README.md
```

---

## System Calls Reference

| System Call | Header | Used In | Purpose |
| :--- | :--- | :--- | :--- |
| `fork()` | `<unistd.h>` | Modules 4, 5, 6, 8 | Duplicates the calling process to create a child process |
| `execl()` | `<unistd.h>` | Modules 5, 8 | Replaces the child's address space with `./helper` |
| `waitpid()` | `<sys/wait.h>` | Modules 4, 5, 6, 8 | Waits for child completion and collects exit status |
| `_exit()` | `<unistd.h>` | Modules 4, 5, 6, 8 | Immediately terminates a child process without double-flushing buffers |
| `getpid()` / `getppid()` | `<unistd.h>` | Modules 2, 4, 6, 8 | Retrieves current process ID and parent process ID |
| `kill()` | `<signal.h>` | Module 2 | Sends `SIGTERM` directly to a selected PID |
| `stat()` / `mkdir()` / `chmod()` | `<sys/stat.h>` | Modules 3, 7, 8 | Queries file metadata, creates directories, updates permissions |

---

## Getting Started

### Prerequisites
- **OS:** Ubuntu Linux, Kali Linux, or WSL (POSIX headers required — does not compile natively on Windows CMD/PowerShell without WSL)
- **Compiler:** `g++` (C++17 support) and optionally `make`

### Build & Run (using `Makefile`)

```bash
git clone https://github.com/awais-dev-ai/linux-sysadmin-process-toolkit.git
cd linux-sysadmin-process-toolkit
make run
```

### Build & Run (manually with `g++`)

```bash
g++ -Wall -Wextra -std=c++17 -o toolkit src/main.cpp
g++ -Wall -Wextra -std=c++17 -o helper src/helper.cpp
./toolkit
```

### Clean Build & Runtime Artifacts

```bash
make clean
```

---

## Security & Input Validation
- **Numeric input guard (`getValidatedInt`):** Clears stream errors and discards invalid input to prevent infinite menu loops on non-numeric entries.
- **Directory sandboxing (`isSafeLocalPath`):** Rejects absolute paths (`/`, `~`) and traversal sequences (`..`) so all file operations stay inside the working directory.
- **Process safety:** Blocks termination attempts against PID `<= 1` (`init`/`systemd`) and the toolkit's own PID.

---

## Documentation
- **Final Report (PDF):** [`docs/OS_Project_Report.pdf`](docs/OS_Project_Report.pdf)
- **Presentation Slides:** [`docs/OS_Project_Presentation_Simple.pptx`](docs/OS_Project_Presentation_Simple.pptx)

---

## Authors

| Name | Registration ID | Institution |
| :--- | :---: | :--- |
| **Awais Ahmad** | `17007` | CUSIT, Peshawar |
| **Abdurrehman** | `17166` | CUSIT, Peshawar |

## License
This project is licensed under the [MIT License](LICENSE).
