# 🧪 Functional Testing and Validation

## 1. Purpose

Functional testing was undertaken to assess whether the Academic Operations Hub supports the operational processes defined in the Business and Functional Requirements document.

Testing focused on demonstrating functionality within a simulated academic environment.

## 2. Functional Test Summary

| Test ID | Test Area | Outcome |
|---|---|---|
| FT01 | SharePoint homepage and navigation | Confirmed |
| FT02 | Operational registers and data ingestion | 15 lists and 965 records reviewed; selected data integrity checks completed |
| FT03 | Recruitment invitation email | Successful, as confirmed by project owner |
| FT04 | Staff availability collection | Successful, as confirmed by project owner |
| FT05 | Power BI reporting and refresh | Confirmed |
| FT06 | SharePoint dashboard preview link | Confirmed |
| FT07 | Six live operational report links | Configured; individual validation outstanding |
| FT08 | AI connection and operational data retrieval | Confirmed |
| FT09 | AI exception analysis and recommendations | Confirmed |
| FT10 | Automatic activation of saved AI skill | Not verified |
| FT11 | Identifier, version history and lookup settings | Configured and verified |
| FT12 | PowerShell data quality checks | 397 records reviewed; nine exceptions reported |
| FT13 | SharePoint group permission review | Site and Recruitment Campaigns permissions reviewed |

## 3. AI Functional Test

The AI Operations Assistant retrieved and analysed connected SharePoint records to identify staffing shortfalls, outstanding tasks and potential teaching allocation conflicts.

The findings were reviewed against operational records. No autonomous record updates or communications were performed.

## 4. Data Integrity and Governance Test

On 27 December, a PowerShell review was used to verify mandatory and unique identifiers, version history and protected lookup relationships. The data quality script ran successfully and produced the expected exceptions for review.

[View data integrity and governance test results](Data_Integrity_and_Governance_Test.md) | [View PowerShell script](../03_SharePoint/Academic_Hub_Data_Quality_Check.ps1)

## 5. Testing Boundaries

The project is a functional portfolio prototype rather than a production deployment.

The following areas require further validation before institutional implementation:

- Production security and access permissions.
- Detailed automation trigger conditions and error handling.
- Cross-semester reporting.
- Multi-user Power BI access.
- Production data protection and AI governance review.
- Performance and scalability.

## 6. Requirements Traceability

Testing and acceptance criteria are documented in the following project documents:

- [Business and Functional Requirements](../01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx)
- [System Architecture and Workflows](../01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx)
- [Standard Operating Procedure](../01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx)

## 7. Supporting Evidence

Functional test outputs and screenshots provide supporting evidence of the implemented prototype.

Private account details and personal information are excluded from public testing evidence.

[← Return to Project Overview](../README.md)
