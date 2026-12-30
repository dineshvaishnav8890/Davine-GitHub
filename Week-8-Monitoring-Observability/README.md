\# 🚀 Week 8 – Monitoring, Logging \& Observability



\## 📌 Project Overview



This project demonstrates the implementation of a practical \*\*Monitoring, Logging, and Observability Environment\*\* using industry-standard DevOps tools.



The primary objective is to monitor system performance, collect infrastructure metrics, visualize resource utilization, explore Linux system logs, and configure alerts for identifying potential performance issues.



The monitoring environment is deployed using Docker Compose and integrates \*\*Prometheus, Grafana, and Node Exporter\*\*.



This project also covers Linux log analysis, ELK Stack fundamentals, PromQL queries, and controlled CPU load testing.



\---



\## 🎯 Project Objectives



\- Deploy Prometheus for infrastructure metrics collection.

\- Configure Grafana for monitoring dashboards and visualization.

\- Install and configure Node Exporter.

\- Monitor CPU, memory, disk usage, and system uptime.

\- Configure Prometheus as a Grafana data source.

\- Create a centralized monitoring dashboard.

\- Explore Linux system and application logs.

\- Understand the ELK Stack architecture.

\- Configure a High CPU Usage Alert.

\- Generate controlled CPU load and observe performance changes.

\- Investigate logs and understand basic troubleshooting workflows.



\---



\## 🛠️ Technologies \& Tools Used



| Technology | Purpose |

|---|---|

| Linux (Ubuntu / WSL2) | Operating environment |

| Docker | Containerization |

| Docker Compose | Multi-container management |

| Prometheus | Metrics collection and monitoring |

| Grafana | Dashboards and visualization |

| Node Exporter | Linux system metrics exporter |

| PromQL | Metrics query language |

| stress-ng | Controlled CPU load testing |

| Journalctl | Linux system log analysis |

| ELK Stack | Centralized logging concepts |

| Git \& GitHub | Version control and project documentation |



\---



\## 🏗️ Monitoring Architecture



The project follows a Prometheus-based monitoring architecture.



```text

&#x20;            Linux Environment

&#x20;                   |

&#x20;                   |

&#x20;             Node Exporter

&#x20;                   |

&#x20;                   | Metrics

&#x20;                   v

&#x20;              Prometheus

&#x20;                   |

&#x20;                   | PromQL Queries

&#x20;                   v

&#x20;                Grafana

&#x20;                   |

&#x20;                   |

&#x20;            Monitoring Dashboard

&#x20;                   |

&#x20;                   v

&#x20;             CPU Usage Alert

```



\### Architecture Components



\*\*1. Linux Environment\*\*

\- Provides the operating environment.

\- Generates system and application logs.

\- Provides CPU, memory, disk, and uptime metrics.



\*\*2. Node Exporter\*\*

\- Collects system-level metrics.

\- Exposes metrics through port `9100`.

\- Provides information about CPU, memory, disk, and system resources.



\*\*3. Prometheus\*\*

\- Scrapes metrics from Node Exporter.

\- Stores time-series monitoring data.

\- Supports querying through PromQL.



\*\*4. Grafana\*\*

\- Connects to Prometheus as a data source.

\- Displays system metrics through dashboards.

\- Supports alert rule configuration.



\*\*5. Alerting\*\*

\- Monitors CPU usage against a configured threshold.

\- Helps identify potential performance issues.



\---



\## 📁 Project Structure



```text

Week-8-Monitoring-Observability/

│

├── prometheus/

│   └── prometheus.yml

│

├── docs/

│   └── elk-stack-overview.md

│

├── screenshots/

│   ├── prometheus-dashboard.png

│   ├── prometheus-targets.png

│   ├── node-exporter.png

│   ├── grafana-dashboard.png

│   ├── linux-logs.png

│   ├── high-cpu-alert.png

│   ├── high-cpu-alert-status.png

│   ├── prometheus-cpu-metrics.png

│   ├── cpu-before.png

│   ├── cpu-during.png

│   ├── cpu-after.png

│   └── troubleshooting-logs.png

│

├── docker-compose.yml

├── README.md

│

└── \[Additional project files]

```



\---



\## ⚙️ Installation \& Configuration



\### Prerequisites



Ensure the following tools are installed:



\- Ubuntu / Linux

\- Docker Engine

\- Docker Compose

\- Git

\- Internet connection



\### Step 1: Clone the Repository



```bash

git clone <YOUR\_GITHUB\_REPOSITORY\_URL>

```



Navigate to the project directory:



```bash

cd Week-8-Monitoring-Observability

```



\### Step 2: Configure Prometheus



Prometheus configuration file:



`prometheus/prometheus.yml`



```yaml

global:

&#x20; scrape\_interval: 15s

&#x20; evaluation\_interval: 15s



scrape\_configs:

&#x20; - job\_name: "prometheus"

&#x20;   static\_configs:

&#x20;     - targets: \["localhost:9090"]



&#x20; - job\_name: "node-exporter"

&#x20;   static\_configs:

&#x20;     - targets: \["node-exporter:9100"]

```



\*\*Configuration Explanation:\*\*



\- `scrape\_interval`: Collects metrics every 15 seconds.

\- `evaluation\_interval`: Evaluates rules every 15 seconds.

\- `prometheus`: Monitors the Prometheus service itself.

\- `node-exporter`: Collects system metrics from Node Exporter.



\### Step 3: Deploy Monitoring Services



Validate the Docker Compose configuration:



```bash

docker compose config

```



Start all services:



```bash

docker compose up -d

```



Check running containers:



```bash

docker ps

```



View container logs:



```bash

docker compose logs

```



\### Step 4: Access Monitoring Services



| Service | URL | Port |

|---|---|---|

| Prometheus | http://localhost:9090 | 9090 |

| Grafana | http://localhost:3000 | 3000 |

| Node Exporter | http://localhost:9100/metrics | 9100 |



Grafana initial credentials:



```text

Username: admin

Password: admin

```



Change the default password during the initial login.



\### Step 5: Configure Grafana Data Source



1\. Open Grafana.

2\. Navigate to Connections → Data Sources.

3\. Select Add data source.

4\. Choose Prometheus.

5\. Configure the following URL:



```text

http://prometheus:9090

```



6\. Click Save \& Test.

7\. Verify that the data source connection is successful.



\---



\## 📊 System Monitoring with PromQL



Prometheus Query Language (PromQL) is used to retrieve and analyze system metrics.



\### 1. CPU Usage



```promql

100 \* (1 - avg by (instance) (

&#x20; rate(node\_cpu\_seconds\_total{mode="idle"}\[5m])

))

```



\*\*Purpose:\*\* Calculates CPU utilization percentage.



\### 2. Memory Usage



```promql

100 \* (

&#x20; 1 -

&#x20; node\_memory\_MemAvailable\_bytes /

&#x20; node\_memory\_MemTotal\_bytes

)

```



\*\*Purpose:\*\* Calculates the percentage of used memory.



\### 3. Disk Usage



```promql

100 \* (

&#x20; 1 -

&#x20; node\_filesystem\_avail\_bytes{

&#x20;   mountpoint="/",

&#x20;   fstype!="tmpfs"

&#x20; }

&#x20; /

&#x20; node\_filesystem\_size\_bytes{

&#x20;   mountpoint="/",

&#x20;   fstype!="tmpfs"

&#x20; }

)

```



\*\*Purpose:\*\* Calculates disk utilization for the root filesystem.



\### 4. System Uptime



```promql

(time() - node\_boot\_time\_seconds) / 3600

```



\*\*Purpose:\*\* Displays system uptime in hours.



\---



\## 📈 Grafana Monitoring Dashboard



A Grafana dashboard was configured to visualize important system performance metrics.



\### Dashboard Panels



| Panel | Description |

|---|---|

| CPU Usage | Displays CPU utilization percentage |

| Memory Usage | Displays memory utilization percentage |

| Disk Usage | Displays root filesystem utilization |

| System Uptime | Displays system uptime in hours |



The dashboard helps administrators monitor resource utilization and identify potential performance issues.



\---



\## 🚨 Alert Configuration



A High CPU Usage Alert was configured in Grafana.



\*\*Alert Configuration:\*\*



| Parameter | Configuration |

|---|---|

| Alert Name | High CPU Usage Alert |

| Metric | CPU Utilization |

| Threshold | Above 80% |

| Pending Period | 1 minute |

| Evaluation Interval | 1 minute |

| Severity | Warning |



\*\*Alert Logic:\*\*



When CPU utilization remains above 80% for the configured pending period, the alert can transition to the Firing state.



The alert helps identify unusually high CPU utilization and supports proactive troubleshooting.



\---



\## 🖥️ Linux Log Monitoring



Linux system logs were explored to understand system activity and troubleshoot errors.



\### Important Log Commands



View available log files:



```bash

ls -lah /var/log/

```



View recent system logs:



```bash

sudo tail -n 30 /var/log/syslog

```



Monitor logs in real time:



```bash

sudo tail -f /var/log/syslog

```



View authentication logs:



```bash

sudo tail -n 30 /var/log/auth.log

```



Search for failed authentication attempts:



```bash

sudo grep -i "failed" /var/log/auth.log

```



View recent system journal entries:



```bash

sudo journalctl -n 30

```



View system errors:



```bash

sudo journalctl -p err -n 20

```



View Docker service logs:



```bash

sudo journalctl -u docker -n 30

```



View monitoring container logs:



```bash

docker logs prometheus --tail 30

docker logs grafana --tail 30

docker logs node-exporter --tail 30

```



\*Note: Log file availability depends on the Linux distribution and WSL configuration. Journal and Docker logs can be used where traditional log files are unavailable.\*



\---



\## 🔍 ELK Stack Overview



The ELK Stack is a centralized logging solution consisting of three main components.



| Component | Purpose |

|---|---|

| Elasticsearch | Stores, indexes, and searches log data |

| Logstash | Collects, processes, and transforms logs |

| Kibana | Provides log visualization and dashboards |



\### ELK Workflow



```text

Log Sources

&#x20;    |

&#x20;    v

Logstash / Beats

&#x20;    |

&#x20;    v

Elasticsearch

&#x20;    |

&#x20;    v

Kibana

&#x20;    |

&#x20;    v

Log Analysis \& Visualization

```



ELK is primarily used for centralized log management, while Prometheus and Grafana are primarily used for metrics monitoring and visualization.



For this assignment, the ELK Stack architecture and its purpose were studied and documented.



\---



\## 🔥 Hands-on Activity: CPU Load Testing



A controlled CPU load test was performed using `stress-ng`.



\### Step 1: Install stress-ng



```bash

sudo apt update

sudo apt install stress-ng -y

```



\### Step 2: Generate CPU Load



```bash

stress-ng --cpu 2 --timeout 60s

```



\*\*Command Explanation:\*\*



\- `--cpu 2`: Starts two CPU workers.

\- `--timeout 60s`: Automatically stops the test after 60 seconds.



\### Step 3: Monitor CPU Usage



During the test:



1\. Observe CPU usage in Grafana.

2\. Run the CPU PromQL query in Prometheus.

3\. Compare normal and increased CPU utilization.

4\. Check the High CPU Usage Alert status.

5\. Investigate relevant system and container logs.



\### Step 4: Restore Normal Operation



The stress test automatically stops after 60 seconds.



Check the Grafana dashboard again to observe CPU utilization returning towards normal levels.



\### Troubleshooting Workflow



```text

Monitor CPU Usage

&#x20;      |

&#x20;      v

Identify High CPU Utilization

&#x20;      |

&#x20;      v

Check Grafana Alert Status

&#x20;      |

&#x20;      v

Query Prometheus Metrics

&#x20;      |

&#x20;      v

Investigate Linux Logs

&#x20;      |

&#x20;      v

Identify Possible Cause

&#x20;      |

&#x20;      v

Stop CPU Load Test

&#x20;      |

&#x20;      v

Verify Normal Operation

```



\---



\## 📸 Project Screenshots



The `screenshots/` directory contains visual evidence of the monitoring environment and practical activities.



| Screenshot | Description |

|---|---|

| prometheus-targets.png | Prometheus scrape targets |

| node-exporter.png | Node Exporter metrics |

| grafana-dashboard.png | Grafana monitoring dashboard |

| linux-logs.png | Linux log exploration |

| high-cpu-alert.png | Alert rule configuration |

| high-cpu-alert-status.png | Alert status |

| prometheus-cpu-metrics.png | CPU metrics in Prometheus |

| cpu-before.png | CPU utilization before testing |

| cpu-during.png | CPU utilization during testing |

| cpu-after.png | CPU utilization after testing |

| troubleshooting-logs.png | Troubleshooting log evidence |



\*Add the actual screenshots to this directory and update the filenames in this table if necessary.\*



\---



\## 🧠 Key Learnings



Through this project, I gained practical experience in:



\- Deploying monitoring infrastructure with Docker Compose.

\- Configuring Prometheus scrape targets.

\- Understanding Node Exporter and system metrics.

\- Writing PromQL queries for infrastructure monitoring.

\- Building Grafana dashboards.

\- Configuring threshold-based alert rules.

\- Exploring Linux system and application logs.

\- Understanding centralized logging using the ELK Stack.

\- Performing controlled CPU load testing.

\- Investigating system performance and troubleshooting issues.

\- Understanding the importance of observability in DevOps environments.



\---



\## 🏁 Conclusion



This project demonstrates a practical monitoring and observability workflow using Prometheus, Grafana, and Node Exporter.



It provides hands-on experience with infrastructure metrics, dashboard visualization, alert configuration, Linux log analysis, and controlled performance testing.



The implementation strengthens foundational DevOps skills in system monitoring, troubleshooting, and operational visibility.



\---



\## 👨‍💻 Author



\*\*Dinesh Vaishnav\*\*



DevOps \& Cloud Technology Learner



\- GitHub: https://github.com/dineshvaishnav8890

\- LinkedIn: https://www.linkedin.com/in/dinesh-chand-vaishnav-2008b7265



\---



⭐ If you find this project useful, feel free to explore the repository and its implementation.



