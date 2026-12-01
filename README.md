
# Linux Server Health Monitoring

A Bash-based monitoring tool built on Red Hat Enterprise Linux 9 to check basic Linux server health from the command line.

The project monitors CPU, memory, disk usage, running processes, and system load average. It generates health reports and stores monitoring output in log files.

## Features

- CPU usage monitoring
- Memory usage monitoring
- Disk space monitoring
- Process monitoring
- Load average monitoring
- Combined server health report
- Timestamped monitoring logs

## Project Structure

```text
linux-server-health-monitoring/
├── docs/
├── scripts/
├── screenshots/
├── logs/
├── monitor_all.sh
├── README.md
├── LICENSE
└── .gitignore
```

## Requirements

- Red Hat Enterprise Linux 9
- Bash
- Linux command-line utilities

## Usage

### 1. Clone the repository

```bash
git clone https://github.com/aditya-walzade/linux-server-health-monitoring.git
```

### 2. Navigate to the project directory

```bash
cd linux-server-health-monitoring
```

### 3. Make the scripts executable

```bash
chmod +x monitor_all.sh scripts/*.sh
```

### 4. Run the monitoring tool

```bash
./monitor_all.sh
```

The script runs the monitoring checks and displays the server health reports in the terminal.

## Monitoring Details

| Component | Description |
|---|---|
| CPU | Checks CPU usage and threshold status |
| Memory | Reports total, used and available memory |
| Disk | Checks filesystem disk usage |
| Processes | Displays CPU-consuming processes |
| Load Average | Reports 1, 5 and 15-minute load averages |

## Technologies

| Technology | Usage |
|---|---|
| Red Hat Enterprise Linux 9 | Operating system |
| Bash | Monitoring automation |
| Linux utilities | System information and monitoring |
| Git | Version control |
| GitHub | Project hosting |

## Screenshots

<details>
<summary><strong>Project Structure</strong></summary>

![Project Structure](screenshots/01-project-structure.png)

</details>

<details>
<summary><strong>Individual Monitoring Reports</strong></summary>

**CPU Monitoring**

![CPU Monitoring](screenshots/02-cpu-monitoring.png)

**Disk Monitoring**

![Disk Monitoring](screenshots/03-disk-monitoring.png)

**Memory Monitoring**

![Memory Monitoring](screenshots/04-memory-monitoring.png)

**Process Monitoring**

![Process Monitoring](screenshots/05-process-monitoring.png)

**Load Average Monitoring**

![Load Average Monitoring](screenshots/06-load-average-monitoring.png)

</details>

<details>
<summary><strong>Complete Monitoring Execution</strong></summary>

![Full Monitoring Part 1](screenshots/07_full_monitoring_part1.png)

![Full Monitoring Part 2](screenshots/08_full_monitoring_part2.png)

![Full Monitoring Part 3](screenshots/09_full_monitoring_part3.png)

</details>

## Project Purpose

- Practice Linux server administration.
- Automate monitoring tasks using Bash.
- Understand Linux resource utilization.
- Work with monitoring thresholds and logs.
- Manage projects using Git and GitHub.

## License

This project is licensed under the MIT License.
