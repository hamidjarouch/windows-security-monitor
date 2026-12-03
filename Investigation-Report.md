# SOC Investigation Report — 001

## Investigation Details

- Date: December 3, 2026
- Category: Failed Authentication
- Environment: Personal Windows Endpoint
- Investigation Type: Educational SOC Lab
- Preliminary Severity: Low

## Executive Summary

During a review of Windows Security Event Logs, 59 failed authentication events were identified within a 24-hour period.

The investigation focused on identifying the origin of these events, examining associated processes, and verifying executable authenticity.

## Evidence Collected

| Indicator | Finding |
|---|---|
| Event ID | 4625 |
| Failed authentication events | 59 |
| Observed logon type | 2 — Interactive |
| Observed source | Local endpoint |
| Associated processes | msedge.exe, ChatGPT.exe |
| Microsoft Edge signature | Valid — Microsoft Corporation |
| ChatGPT signature | Valid — OpenAI |

## Investigation Methodology

1. Reviewed Windows Security Event Logs.
2. Filtered authentication events.
3. Examined failed login details.
4. Identified associated processes.
5. Verified executable digital signatures.
6. Automated event counting using PowerShell.
7. Developed and tested basic detection logic.
8. Implemented continuous security monitoring.

## Findings

The reviewed executable signatures were valid. No evidence of remote intrusion or compromise was identified within the reviewed events.

The exact root cause of the authentication failures remains unconfirmed.

## Recommendations

- Continue monitoring authentication events.
- Investigate recurring authentication failures.
- Correlate failed and successful login events.
- Improve detection rules to reduce false positives.

## Conclusion

This investigation demonstrated practical experience in Windows log analysis, alert triage, process investigation, digital signature verification, and security automation.

## Tools Used

- Windows Event Viewer
- PowerShell
- Windows Security Event Logs
- Authenticode

## Privacy

Personal identifiers and raw security logs have been excluded from this public report.
