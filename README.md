# Linux Network Troubleshooter

A Bash-based Linux networking diagnostic tool that checks network configuration, DNS resolution, and HTTPS connectivity. The script generates timestamped reports and returns an exit code based on the diagnostic results.

## Features

- Displays the current date and hostname.
- Shows network interfaces and IP addresses.
- Displays routing table information.
- Checks DNS resolution using `getent`.
- Tests HTTPS connectivity using `curl`.
- Generates timestamped diagnostic reports.
- Counts successful and failed checks.
- Reports the final network status as `HEALTHY` or `ISSUES DETECTED`.
- Returns an appropriate exit code for automation and monitoring.

## Technologies Used

- Linux
- Bash scripting
- `ip` command
- `getent`
- `curl`
- `tee`
- Git and GitHub

## Project Structure

```text
network-troubleshooter/
├── network-check.sh
├── README.md
├── .gitignore
└── reports/
    └── network-report-YYYY-MM-DD_HH-MM-SS.txt
```

## Prerequisites

- A Linux environment such as Ubuntu.
- Bash shell.
- `ip` networking utility.
- `getent` utility.
- `curl` command.
- `tee` and other standard Linux utilities.

If `curl` is not installed, install it on Ubuntu or Debian:

```bash
sudo apt update
sudo apt install curl
```

## Installation

Clone the repository:

```bash
git clone https://github.com/Mohammad-Bashar/linux-network-troubleshooter.git
```

Navigate to the project directory:

```bash
cd linux-network-troubleshooter
```

Make the script executable:

```bash
chmod +x network-check.sh
```

## Usage

Run the diagnostic script:

```bash
./network-check.sh
```

The script checks the network configuration, DNS resolution, and HTTPS connectivity. It displays the results in the terminal and saves a timestamped report in the `reports/` directory.

## Example Output

```text
---------- DNS CHECK ----------
PASS: DNS resolution is working.

---------- WEBSITE CONNECTION CHECK ----------
PASS: Website connection is working.

======================================
          FINAL SUMMARY
======================================
Checks Passed: 2
Checks Failed: 0
FINAL STATUS: HEALTHY
Network check completed!
======================================
```

*Example output is illustrative; actual results depend on your network environment.*

## Exit Codes

The script uses exit codes to indicate the result:

- `0` — All configured checks passed.
- `1` — One or more checks failed.

Check the exit code after running the script:

```bash
./network-check.sh
echo $?
```

Exit codes are useful when integrating scripts with cron jobs, monitoring systems, and other automation tools.

## Learning Objectives

This project demonstrates practical experience with:

- Linux command-line operations.
- Bash scripting and conditional statements.
- Network interface and routing inspection.
- DNS resolution troubleshooting.
- HTTPS connectivity testing.
- Report generation and file handling.
- Basic monitoring and exit-code handling.

## Future Improvements

- Add default gateway reachability checks.
- Support configurable hosts and URLs.
- Add clearer error messages and logging.
- Schedule regular diagnostic checks using cron.
- Add additional network tests and monitoring features.

## Author

**Mohammad Bashar**

GitHub: [Mohammad-Bashar](https://github.com/Mohammad-Bashar)
