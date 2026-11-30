\# Project Technical Documentation



\## Linux Server Health Monitoring



\*\*Project:\*\* Linux Server Health Monitoring  

\*\*OS:\*\* Red Hat Enterprise Linux 9  

\*\*Language:\*\* Bash



\---



\## 1. Overview



This project is a Bash-based Linux server monitoring tool designed to monitor essential system resources and generate monitoring reports.



It uses standard Linux command-line utilities and individual shell scripts to collect system health information.



\## 2. Monitoring Capabilities



| Component | Purpose |

|---|---|

| CPU | Monitor CPU utilization |

| Memory | Monitor RAM utilization |

| Disk | Monitor filesystem usage |

| Load | Check system load average |

| Processes | Monitor running processes |

| Reports | Generate monitoring reports |

| Logs | Store monitoring output |



\## 3. Architecture



The main script coordinates the individual monitoring scripts.



```text

&#x20;               monitor\_all.sh

&#x20;                     |

&#x20;      +--------------+--------------+

&#x20;      |              |              |

&#x20;      v              v              v

&#x20;  CPU Monitor   Memory Monitor   Disk Monitor

&#x20;      |              |              |

&#x20;      +--------------+--------------+

&#x20;                     |

&#x20;            +--------+--------+

&#x20;            |                 |

&#x20;            v                 v

&#x20;       Load Monitor      Process Monitor

&#x20;            |

&#x20;            v

&#x20;      Monitoring Reports

```



\## 4. Technologies



\- Red Hat Enterprise Linux 9

\- Bash

\- Linux command-line utilities

\- Git

\- GitHub



\## 5. Execution



Execute the monitoring tool from the project directory:



```bash

./monitor\_all.sh

```



\## 6. Logging and Reports



The monitoring scripts collect system information and store monitoring output in log files.



These logs can be used for:



\- Reviewing monitoring results

\- Troubleshooting system issues

\- Observing resource utilization

\- Reviewing previous monitoring executions



\## 7. Learning Objectives



This project demonstrates practical skills in:



\- Linux system administration

\- Bash scripting

\- Linux resource monitoring

\- Shell script execution

\- Log management

\- Git version control

\- GitHub project management



\## 8. Future Enhancements



\- Configurable monitoring thresholds

\- Automated monitoring using Cron

\- Alert notifications

\- Improved monitoring reports

\- Additional Linux distribution support



\---



\*\*Project 01 — Linux Administration\*\*



