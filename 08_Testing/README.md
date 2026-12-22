# 🧪 Functional Testing and Validation

## 1. Purpose

Functional testing was undertaken to assess whether the Academic Operations Hub supports the operational processes defined in the Business and Functional Requirements document.

Testing focused on demonstrating functionality within a simulated academic environment.

## 2. Functional Test Summary

| Test ID | Test Area | Outcome |
|---|---|---|
| FT01 | SharePoint homepage and navigation | Confirmed |
| FT02 | Operational registers and data ingestion | Implemented; full integrity audit not performed |
| FT03 | Recruitment invitation email | Successful, as confirmed by project owner |
| FT04 | Staff availability collection | Successful, as confirmed by project owner |
| FT05 | Power BI reporting and refresh | Confirmed |
| FT06 | SharePoint dashboard preview link | Confirmed |
| FT07 | Six live operational report links | Configured; individual validation outstanding |
| FT08 | AI connection and operational data retrieval | Confirmed |
| FT09 | AI exception analysis and recommendations | Confirmed |
| FT10 | Automatic activation of saved AI skill | Not verified |

## 3. AI Functional Test

The AI Operations Assistant retrieved and analysed connected SharePoint records to identify staffing shortfalls, outstanding tasks and potential teaching allocation conflicts.

The findings were reviewed against operational records. No autonomous record updates or communications were performed.

## 4. Testing Boundaries

The project is a functional portfolio prototype rather than a production deployment.

The following areas require further validation before institutional implementation:

- Production security and access permissions.
- Detailed automation trigger conditions and error handling.
- Cross-semester reporting.
- Multi-user Power BI access.
- Data protection and AI governance.
- Performance and scalability.

## 5. Requirements Traceability

Testing and acceptance criteria are documented in the following project documents:

- [Business and Functional Requirements](../01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx)
- [System Architecture and Workflows](../01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx)
- [Standard Operating Procedure](../01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx)

## 6. Supporting Evidence

Functional test outputs and screenshots provide supporting evidence of the implemented prototype.

Private account details and personal information are excluded from public testing evidence.

[← Return to Project Overview](../README.md)
