# System Health Check Automation Tool

## Overview

The **System Health Check Automation Tool** is a Linux shell scripting project that monitors the overall health of a system. It is a menu-driven Bash application that collects system information, generates reports, and stores historical data in CSV format for future analysis.

This project was developed as a Linux mini-project and demonstrates the use of Linux commands, Bash scripting, file handling, and basic system administration.

---

## Features

- Menu-driven interface
- Live System Status Monitoring
- CPU Usage Monitoring
- Memory Usage Monitoring
- Disk Usage Monitoring
- System Uptime Monitoring
- Generate timestamped health reports
- Store historical records in CSV format
- View report history
- Health Summary (Average CPU & Memory Usage)
- Simple and lightweight implementation using Bash

---

## Technologies Used

- Bash Shell Scripting
- Red Hat Enterprise Linux 9
- VirtualBox
- Linux Commands:
  - `top`
  - `free`
  - `df`
  - `uptime`
  - `hostname`
  - `date`
  - `awk`
  - `grep`
  - `tail`

---

## Project Structure

```
SystemHealthMonitor/
│
├── health_monitor.sh
├── reports/
│   ├── health_log.csv
│   └── report_<date>_<time>.txt
└── README.md
```

---

## Menu Options

```
1. Live System Status
2. Generate Health Report
3. View History
4. Health Summary
5. Exit
```

---

## Sample Report

```
==========================================
SYSTEM HEALTH REPORT
==========================================

Date       : 31-07-2026
Time       : 21:30:15
Hostname   : localhost

CPU Usage  : 7.2%
Memory     : 42.5%
Disk Usage : 28%
Uptime     : up 2 hours
```

---

## CSV Format

```
Date,Time,CPU,Memory,Disk,Uptime
31-07-2026,21:30:15,7.2,42.5,28%,up 2 hours
31-07-2026,22:00:20,6.8,43.1,28%,up 2 hours
```

---

## How to Run

1. Open the terminal.
2. Navigate to the project directory.

```bash
cd SystemHealthMonitor
```

3. Make the script executable.

```bash
chmod +x health_monitor.sh
```

4. Run the application.

```bash
./health_monitor.sh
```

---

## Learning Outcomes

This project demonstrates:

- Bash Shell Scripting
- Linux System Monitoring
- Menu-driven Programming
- File Handling
- CSV Data Management
- Linux Command Usage
- Report Generation

---

## Future Enhancements

- Automatic scheduling using Cron
- Email notifications
- Color-coded terminal output
- Health score calculation
- HTML dashboard
- Service monitoring
- Disk cleanup automation

---

## Author

**Swaraj Dalvi**

Electronics and Computer Science Engineering Student

---

## License

This project is developed for educational purposes.
