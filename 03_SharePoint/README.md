# 🗂️ SharePoint Configuration

## 1. Purpose

SharePoint Online provides the central operational workspace and structured data store for the Academic Operations Hub.

## 2. Implementation

The SharePoint implementation includes:

- 15 structured operational registers.
- Lookup columns and related records.
- Academic year and semester tracking.
- Filtered list views.
- Six live operational report links.
- A central homepage and navigation.
- A custom burgundy and blush theme.
- Access to Power BI reporting and AI-assisted analysis.

## 3. Configuration and Automation

PowerShell was used to support configuration and bulk administration, reducing repetitive manual setup.

The original Excel and CSV datasets provided the foundation for populating the operational registers.

The data integrity review confirmed mandatory and unique identifiers, version history and deletion protection for linked records. Programme and module lookups are required where essential; staff and room allocation can remain incomplete during planning.

The [PowerShell data quality script](Academic_Hub_Data_Quality_Check.ps1) checks operational records for duplicate invitations, timetable conflicts, recruitment responses, training readiness and payment discrepancies. It runs on demand from an authorised PnP PowerShell connection and makes no record changes.

[View test results](../08_Testing/Data_Integrity_and_Governance_Test.md)

## 4. Related Project Documentation

- [Business and Functional Requirements](../01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx)
- [System Architecture and Workflows](../01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx)
- [Standard Operating Procedure](../01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx)
- [Source Data and Data Preparation](../02_Data/README.md)

## 5. 🔐 Security and Governance

Site permissions were reviewed: Owners have full control, Members can edit and Visitors have read access. Fourteen operational lists inherit site permissions. Recruitment Campaigns retains separate permissions with the same three groups and access levels. No new groups or accounts were created.

Private tenant addresses, credentials and account-specific configuration details are excluded from public project files.

The implementation represents a simulated operational environment rather than a production deployment.

[← Return to Project Overview](../README.md)
