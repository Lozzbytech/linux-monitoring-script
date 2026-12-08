# Linux System & Application Health Monitoring

A lightweight Linux monitoring project built using Bash scripting. It contains two scripts to monitor system resources and check application availability through HTTP status codes.

## Features

### 1. System Health Monitoring
- Monitors CPU usage.
- Monitors memory usage.
- Checks disk space utilization.
- Displays top 5 CPU-consuming processes.
- Generates alerts when resource usage exceeds 80%.

### 2. Application Health Checker
- Checks application availability using HTTP requests.
- Validates HTTP response status codes.
- Identifies applications as UP or DOWN.
- Implements a 10-second request timeout.
- Supports HTTP and HTTPS endpoints.

## Technologies Used

- Linux
- Bash Scripting
- curl
- awk
- grep
- top
- ps
- df
- free

## Project Structure

```text
linux-monitoring/
├── system_health.sh
├── app_health.sh
└── README.md
```

## Prerequisites

- Linux operating system
- Bash shell
- curl installed

Install curl on Ubuntu/Debian:

```bash
sudo apt install curl -y
```

## Usage

Clone the repository:

```bash
git clone <repository-url>
cd linux-monitoring
```

Give execution permissions:

```bash
chmod +x system_health.sh app_health.sh
```

Run system monitoring:

```bash
./system_health.sh
```

Run application health checker:

```bash
./app_health.sh
```

To monitor your own application, update the URL variable inside `app_health.sh`:

```bash
URL="https://your-application.com"
```

## Monitoring Thresholds

| Resource | Alert Threshold |
|---|---:|
| CPU Usage | > 80% |
| Memory Usage | > 80% |
| Disk Usage | > 80% |

## Learning Outcomes

- Linux system administration.
- Bash scripting and automation.
- Resource utilization monitoring.
- HTTP status code validation.
- Basic application health checks.
- Process monitoring and troubleshooting.

## Future Improvements

- Automated monitoring using Cron jobs.
- Email notifications for critical alerts.
- Logging monitoring results to files.
- Support for multiple application URLs.
- Continuous monitoring with configurable intervals.

---

**Author:** Anurag Sharma