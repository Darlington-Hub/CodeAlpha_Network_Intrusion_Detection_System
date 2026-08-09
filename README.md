# Network Intrusion Detection System (NIDS)

## 📌 Project Overview
This project delivers a fully configured, real-time Network Intrusion Detection System (NIDS) deployed using **Suricata 6.0.4** on an Ubuntu environment for **Task 4: Network Intrusion Detection System** under the **CodeAlpha Cybersecurity Internship Program**.

The deployment inspects live packet streams across the primary network card, evaluates network activity against engineered signature rules, logs telemetry to structured JSON format, and enforces dynamic firewall containment.

---

## 🛠️ System Architecture & Workflow
1. **Engine Setup:** Suricata bound to the active network interface (`enp0s3`).
2. **Signature Engineering:** Custom Layer 3 catch-all rules placed inside `/var/lib/suricata/rules/local.rules`.
3. **Telemetry & Log Analysis:** Continuous parsing of `/var/log/suricata/eve.json`.
4. **Automated Response:** Shell playbook (`active_containment.sh`) enforcing `iptables` drop rules against detected threat sources.

---

## 📁 Repository Contents
* `local.rules`: Signature definitions and custom alert parameters.
* `active_containment.sh`: Automated Incident Response script for dynamic threat mitigation.
* `README.md`: Project documentation and setup guidelines.

---

## 👨‍💻 Author & Internship Details
* **Author:** Somtochukwu Darlington Onyeka
* **Domain:** Cybersecurity
* **Task ID:** TASK 4 — Network Intrusion Detection System
* **Organization:** CodeAlpha
