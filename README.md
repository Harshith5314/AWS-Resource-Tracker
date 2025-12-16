# ☁️ AWS Resource Tracker

![AWS](https://img.shields.io/badge/AWS-Cloud-orange) ![Bash](https://img.shields.io/badge/Scripting-Bash-blue) ![DevOps](https://img.shields.io/badge/DevOps-Automation-green)

A comprehensive **Shell Script** to automate the tracking and reporting of AWS resource usage. This tool helps DevOps engineers and admins monitor their cloud infrastructure to prevent "zombie" resources and manage costs effectively.

## 🚀 Key Features

* **📊 Automated Reporting:** Generates a comprehensive daily report of active resources.
* **🔍 Multi-Service Tracking:** Scans and reports on:
    * ✅ **S3 Buckets** (Storage containers)
    * ✅ **EC2 Instances** (Virtual Machines - extracts Instance IDs via JSON parsing)
    * ✅ **Lambda Functions** (Serverless computing)
    * ✅ **IAM Users** (Identity & Access Management)
* **🕒 Cron Integration:** Designed to run automatically in the background.
* **📂 Persistent Logging:** Saves historical data to a local file with precise timestamps.

## 🛠️ Prerequisites

Before running this script, ensure your system has the following installed:

1.  **AWS CLI** (v2 recommended)
    ```bash
    sudo apt install awscli -y
    ```
2.  **jq** (Command-line JSON processor)
    ```bash
    sudo apt install jq -y
    ```
3.  **Configured Credentials**
    ```bash
    aws configure
    ```

## 📂 Installation & Usage

### 1. Clone the Repository
```bash
git clone https://github.com/Harshith1323/aws-resource-tracker.git
```
```
cd aws-resource-tracker
```
### 2. Make the Script Executable
```bash
chmod +x aws_resource_tracker.sh
```

### 3. Run Manually (Test)
```bash
./aws_resource_tracker.sh
```

### Check the output:
```bash
cat resourceTracker
```

# ⏰ Automation (Cron Job)
To schedule this script to run automatically every day at 6:00 PM, add a Cron job.

### Open your crontab:
```bash

crontab -e
```
#### Add the following line (ensure the path is correct):
```bash
0 18 * * * /home/ubuntu/aws-resource-tracker/aws_resource_tracker.sh
```
### 📄 Sample Output Report
The script generates a clean, readable file (resourceTracker) like this:

#### Plaintext
```
################################################
Report generated at: Tue Dec 16 18:00:01 UTC 2025
################################################
Print list of S3 Buckets
2023-01-01 my-app-bucket-v1
2023-05-12 data-backup-logs
---------------------------------
Print list of EC2 Instances
"i-0123456789abcdef0"
"i-0987654321fedcba0"
---------------------------------
Print list of Lambda Functions
```

## 👤 Author

**Harshith Kaduluri**

[![LinkedIn](https://img.shields.io/badge/LinkedIn-Connect_Harshith-blue?style=for-the-badge&logo=linkedin)](https://www.linkedin.com/in/harshithkaduluri5314/)
