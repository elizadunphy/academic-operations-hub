# Data Integrity and Governance Test

**Elizabeth Dunphy | 27 December 2026**

## Purpose

Review the data integrity and governance controls in the Academic Operations Hub and demonstrate repeatable validation using PowerShell. All records are simulated.

## SharePoint configuration

| Control | Before review | Verified after review |
|---|---|---|
| Mandatory record identifiers | 14 of 15 lists | 15 of 15 lists |
| Unique identifier values | 14 of 15 lists | 15 of 15 lists |
| Version history | 15 of 15 lists | 15 of 15 lists |
| Lookup relationships with Restrict Delete | 0 of 26 shown | 26 of 26 |
| Required lookup columns | 8 of 26 | 15 of 26 |

The Programme ID settings were corrected. Required programme and module links were configured; staff and room allocations remain optional during planning. No operational records were changed.

All 965 records across the 15 registers were reviewed before the changes. No duplicate business identifiers or broken populated lookup references were found in the selected checks.

## Data quality check

The [PowerShell script](../03_SharePoint/Academic_Hub_Data_Quality_Check.ps1) was run successfully through an authorised SharePoint connection. It reviewed 397 records across six registers and returned nine exceptions.

| Check | Record references | Finding |
|---|---|---|
| Campaign response count | REC001 | Stored: 12; source responses: 13 |
| Campaign response count | REC007 | Stored: 10; source responses: 11 |
| Response date | INV0010, INV0072 | Two responses outside recorded campaign or invitation dates |
| Room conflict | SES019, SES020 | Overlapping sessions in the same room |
| Staff conflict | SES033, SES034 | Same staff member allocated to overlapping sessions |
| Training readiness | DEL0007, DEL0022, DEL0050 | No verified completed training recorded for the academic year |

No duplicate invitation or payment calculation exceptions were reported by the script. The nine exceptions are retained for review; the script does not automatically correct records.

## Governance

SharePoint site groups were reviewed: Owners (full control), Members (edit) and Visitors (read). Fourteen lists inherit site permissions. Recruitment Campaigns has separate permissions with the same groups and access levels; the later check confirmed it still had separate permissions. No user or group permissions were changed.

The AI Operations Assistant is governed by its existing instructions: authorised access, source-record references, clear separation of findings from recommendations, no autonomous writes or communications, and coordinator review. The previous AI functional test demonstrated retrieval and analysis without modifying records.

## Outcome and limitations

Configuration checks and the data quality script completed successfully. The script identified the same nine expected exceptions as the earlier review. This confirms the selected settings and on-demand checks, not a complete production security audit. An attempted duplicate entry or deletion was not tested against live operational records, and multi-user permissions and connector write restrictions have not been independently validated.

[Return to testing overview](README.md)
