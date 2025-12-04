📌 README.md — Web Recon Toolkit (Kali Linux)

# 🕵️‍♂️ Web Recon Toolkit  
A lightweight, fast, and automated web reconnaissance toolkit built for penetration testing, bug bounty hunting, and OSCP-style assessments.  
Designed to run on **Kali Linux**, this toolkit performs:

- Technology fingerprinting  
- HTTP header inspection  
- Directory & file discovery  
- Port & service scanning  
- Automatic report generation  

---

## 🚀 Features

### 🔍 Technology Fingerprinting  
Uses **WhatWeb** to identify:
- Server types  
- Frameworks  
- CMS  
- Programming languages  
- Plugins  

### 📡 Header Inspection  
Retrieves HTTP response headers to analyze:
- Security headers  
- Server information  
- Cookies  
- Redirects  

### 🗂 Directory Discovery  
Brute-forces hidden files & directories using **ffuf**, ideal for:
- Admin panels  
- Backup files  
- Login pages  
- Sensitive endpoints  

### 🔎 Port & Service Scanning  
Runs an aggressive **Nmap** scan to enumerate:
- Open ports  
- Running services  
- Service versions  
- OS detection  

### 🧾 Automated Reporting  
Saves all scan results into organized output files:

tech-<target>.txt
headers-<target>.txt
dirs-<target>.json
nmap-<target>.txt


---

## 📁 Project Structure


web-recon-toolkit/
│── recon.sh
│── README.md


---

## 🛠 Requirements

Make sure these tools are installed (Kali has most pre-installed):

```bash
sudo apt install whatweb ffuf nmap curl -y


---

## 🛠 Requirements

Make sure these tools are installed (Kali has most pre-installed):

```bash
sudo apt install whatweb ffuf nmap curl -y

▶️ Usage

Run the toolkit:

./recon.sh <target>

Example:

./recon.sh http://testphp.vulnweb.com

📄 Output Files

After running the tool, you will see:

tech-target.txt     → Website technologies
headers-target.txt  → HTTP response headers
dirs-target.json    → ffuf directory discovery results
nmap-target.txt     → Port and service scan

Upload these to GitHub or use them for reporting.

🌐 Example Recon Flow

Identify website technologies

Enumerate directories

Inspect server headers

Scan open ports

Analyze vulnerabilities

This mirrors real-world penetration testing methodology.

📬 Author

Farhan Muntasir
Cybersecurity & Networking
LinkedIn: https://www.linkedin.com/in/farhan-muntasir-326465268/

GitHub: https://github.com/farhan115

🛡 Disclaimer

This toolkit is for educational and authorized security testing only.
Do NOT use it on systems you do not own or have explicit permission to test.


---
