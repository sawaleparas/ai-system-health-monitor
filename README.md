# 🚀 AI-Driven System Health Monitoring & Jenkins Automation Platform

## 📌 Overview

This project is an automated Linux system monitoring platform designed using **Bash, Python, Jenkins, and Docker**.
It collects real-time system metrics, performs anomaly analysis, generates HTML dashboards, and automates execution using a Jenkins CI/CD pipeline.

The goal of this project is to demonstrate **DevOps automation, Linux monitoring, and CI/CD integration** in a lightweight and scalable way.

---

## 🧱 Architecture

```
Linux System
   ↓
Bash Monitoring Agent
   ↓
System Logs + HTML Dashboard
   ↓
Python AI Analyzer
   ↓
Jenkins Pipeline (Docker)
   ↓
Automated Reports & Artifacts
```

---

## ⚙️ Features

* 📊 CPU, Memory, Disk & Load monitoring
* 🧠 Python-based anomaly detection
* 🖥️ HTML health dashboard generation
* 🔄 Automated Jenkins pipeline execution
* 📦 Dashboard archived as Jenkins artifact
* 🐳 Dockerized Jenkins environment
* 📧 Threshold-based alert logic (email-ready)

---

## 🛠️ Tech Stack

* **Linux (Ubuntu / WSL)**
* **Bash Scripting**
* **Python 3**
* **Jenkins (Docker)**
* **Git & GitHub**

---

## 📂 Project Structure

```
ai-system-health-monitor/
│
├── scripts/
│   └── monitor.sh          # System monitoring agent
│
├── reports/
│   └── system_report.html  # Generated HTML dashboard
│
├── analyze.py              # AI analysis module
└── README.md
```

---

## 🚀 How It Works

1. Bash script collects system metrics.
2. Logs and HTML dashboard are generated.
3. Python analyzer processes historical data.
4. Jenkins pipeline automates monitoring.
5. Dashboard is archived as build artifact.

---

## ▶️ Jenkins Pipeline Stages

* Run Monitoring Script
* Run AI Analyzer
* Prepare Dashboard
* Archive Dashboard

---

## 🎯 Learning Objectives

This project demonstrates:

* Linux system monitoring
* Bash automation scripting
* CI/CD pipeline design
* Containerized DevOps workflows
* Basic AI-driven anomaly detection

---

## 👨‍💻 Author

**Paras Sawale**
DevOps & Linux Enthusiast
