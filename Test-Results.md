# Windows Security Monitor — Test Results

**Version:** 1.0  
**Test Date:** December 3, 2026  
**Environment:** Windows PowerShell 5.1

## Test Results

| Test | Result |
|---|---|
| Windows Security Log retrieval | PASS |
| Event ID 4625 filtering | PASS |
| Failed login counting | PASS |
| Digital signature verification | PASS |
| Continuous monitoring | PASS |
| Normal activity detection | PASS |
| Simulated alert detection | PASS |
| Simulated alert file logging | PASS |
| Duplicate alert suppression | PASS |

## Detection Test

- Alert threshold: 5 events
- Simulated failed logins: 7
- Monitoring iterations: 2
- Expected saved alerts: 1
- Actual saved alerts: 1
- Result: PASS

## Conclusion

The application successfully monitored Windows Security Logs and demonstrated alert detection, logging, and duplicate suppression using simulated events.

## Limitations

The alert integration test used simulated events. Alert logging triggered by real authentication failures and additional error-handling scenarios require further testing.

This application is an educational cybersecurity monitoring tool, not a production-ready SIEM.
