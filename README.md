# PowerShell Enterprise Diagnostics & Maintenance Toolkit

## Overview

The PowerShell Enterprise Diagnostics & Maintenance Toolkit is a personal project designed to automate common Windows system administration tasks. The goal of the project is to reduce the time spent on routine maintenance while providing useful system health information in an easy-to-read format.

The toolkit collects diagnostic information about a Windows machine, performs cleanup tasks, generates reports, and keeps logs of all operations. It was built using PowerShell and developed in Visual Studio Code with Git and GitHub for version control.

---

## Features

### System Diagnostics

Collects important system information including:

* Computer name
* Operating system details
* CPU information
* Memory (RAM) statistics
* Disk space usage
* Network information
* Running processes

### Automated Cleanup

Performs basic maintenance tasks such as:

* Removing temporary files
* Clearing Windows temporary folders
* Emptying the Recycle Bin
* Reducing unnecessary disk usage

### Report Generation

Automatically generates timestamped reports in both text and HTML formats.

Reports include:

* Hardware information
* Operating system details
* Storage information
* Network configuration
* System health data

### Logging

Maintains detailed logs of all actions performed by the toolkit, making it easier to troubleshoot issues and track maintenance activities.

### Scheduled Execution

Supports Windows Task Scheduler, allowing diagnostics and cleanup tasks to run automatically at scheduled times.

### Email Notifications

Can send generated reports via email for monitoring and record-keeping purposes.

### Multi-Computer Support

Supports collecting diagnostic information from multiple computers through PowerShell remoting.

---

## Technologies Used

* PowerShell 7
* Windows Management Instrumentation (WMI)
* CIM Cmdlets
* Windows Task Scheduler
* Visual Studio Code
* Git
* GitHub

---

## Project Structure

```text
PowerShell-Enterprise-Diagnostics-Toolkit
│
├── Modules
│   ├── Logging.psm1
│   ├── Diagnostics.psm1
│   ├── Cleanup.psm1
│   ├── Reporting.psm1
│   ├── Email.psm1
│   └── Scheduler.psm1
│
├── Reports
│   ├── HTML
│   └── TXT
│
├── Logs
│
├── Computers.txt
│
├── README.md
│
└── SystemDiagnostics.ps1
```

---

## How to Run

1. Clone the repository:

```powershell
git clone <repository-url>
```

2. Open the project in Visual Studio Code.

3. Open a PowerShell terminal.

4. Run the main script:

```powershell
.\SystemDiagnostics.ps1
```

5. Use the menu to select the desired operation.

---

## Example Use Cases

* Performing routine system maintenance
* Monitoring workstation health
* Generating system inventory reports
* Learning PowerShell automation
* Demonstrating Windows administration skills
* Practicing scripting and troubleshooting

---

## Lessons Learned

Through this project I gained practical experience with:

* PowerShell scripting
* Modular script design
* Error handling
* Automation of repetitive tasks
* System administration concepts
* Version control using Git and GitHub
* Report generation and logging

---

## Future Improvements

Planned enhancements include:

* PDF report generation
* Advanced system health scoring
* Performance monitoring dashboards
* Event log analysis
* Automatic alerting for low disk space and high resource usage
* Enhanced remote management capabilities

## Author

Sean Zenda

Bachelor of Science in Information Technology Student

This project was created as part of my personal portfolio to demonstrate practical skills in PowerShell automation, Windows administration, and IT operations.
