# Windows Security Monitor

A PowerShell-based security monitoring tool designed to detect repeated failed Windows login attempts in near real time.

## Project Overview

This project was developed as part of my hands-on cybersecurity training toward becoming a SOC Analyst.

## Features

- Windows Security Event Log monitoring
- Event ID 4625 detection
- Automatic checks every 10 seconds
- Five-minute analysis window
- Configurable alert threshold
- Color-coded security alerts
- Automatic alert logging
- Error handling
- Duplicate alert suppression during continuous alerts

## Technologies

- PowerShell
- Windows Event Viewer
- Windows Security Event Logs
- Authenticode

## Practical Investigation

During my initial investigation, I identified 59 failed login events within a 24-hour period.

I investigated the associated processes and verified the digital signatures of Microsoft Edge and ChatGPT.

No evidence of compromise was identified in the reviewed events. The exact cause of the authentication failures remains unconfirmed.

## How to Run

1. Download SecurityMonitor.ps1.
2. Open PowerShell as administrator.
3. Navigate to the script directory.
4. Run: `.\SecurityMonitor.ps1`
5. Press Ctrl+C to stop monitoring.

## Testing

- Security log retrieval: Passed
- Event filtering: Passed
- Simulated alert logic: Passed
- Continuous monitoring: Passed
- Test file logging: Passed
- End-to-end alert logging: Pending

## Skills Developed

- Security Log Analysis
- Alert Triage
- Process Investigation
- Digital Signature Verification
- PowerShell Automation
- Detection Engineering Fundamentals

## Limitations

This is an educational security monitoring tool, not a production-ready SIEM. Repeated failed logins do not necessarily indicate malicious activity.

## About the Author

Second-year BMIS student pursuing a career in cybersecurity, SOC operations, and Cloud Security.
