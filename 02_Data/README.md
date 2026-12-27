# 📊 Project Data

## 1. Purpose

This folder contains the simulated datasets developed to support the design, implementation and functional testing of the Academic Operations Hub.

The data was designed to represent a realistic academic administration environment for the 2027/28 academic year.

## 2. Data Creation

Synthetic datasets were developed with AI assistance, based on the operational requirements and data relationships defined for the project.

The datasets represent interconnected academic administration activities, including programme management, student registration, staffing, teaching schedules, room allocation and operational task management.

Unique identifiers were used to support relationships between operational records.

## 3. Data Preparation and Ingestion

The original datasets were prepared in Microsoft Excel and subsequently converted to CSV format for ingestion into SharePoint.

The initial data ingestion populated nine operational lists containing 525 records.

| Dataset | Records |
|---|---:|
| Programmes | 3 |
| Academic Staff | 28 |
| Operational Staff | 5 |
| Rooms | 19 |
| Modules | 11 |
| Programme Modules | 12 |
| Students | 300 |
| Teaching Sessions | 57 |
| Operational Tasks | 90 |
| **Total** | **525** |

Six additional operational registers were subsequently introduced to support recruitment, training, teaching delivery and simulated finance submissions.

## 4. Data Lifecycle

```mermaid
flowchart TD
    A[Business and Functional Requirements] --> B[Data Structure and Relationships]
    B --> C[Synthetic Data Creation]
    C --> D[Excel Source Workbooks]
    D --> E[CSV Import Files]
    E --> F[SharePoint Operational Registers]
    F --> G[Power Automate Workflows]
    F --> H[Power BI Reporting]
    F --> I[Live Operational Reports]
    F --> J[AI-Assisted Analysis]
```

## 5. Folder Contents

| Folder | Purpose |
|---|---|
| [01_Source_Excel](01_Source_Excel/) | Original Excel workbooks used during data preparation. |
| [02_Import_CSV](02_Import_CSV/) | CSV datasets prepared for SharePoint ingestion. |

The source and import files represent different stages of the data lifecycle and are retained for traceability and reproducibility.

## 6. Related Design Documentation

The data structure and ingestion process support the requirements and architecture defined in the following documents:

- [Business and Functional Requirements](../01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx)
- [System Architecture and Workflows](../01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx)
- [Standard Operating Procedure](../01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx)

## 7. Data Privacy and Governance

All operational datasets are synthetic and intended for demonstration purposes. The original source files are retained separately from live operational records. The 27 December review covered 965 SharePoint records across 15 registers.

Public project files must exclude real email addresses, personal information, credentials and private system configuration details.

Identifiers are mandatory and unique, version history is enabled and existing lookup relationships are protected against deletion of referenced records. On-demand data quality checks support coordinator review.

The datasets are not intended for production academic administration or financial processing.

[View data integrity and governance test](../08_Testing/Data_Integrity_and_Governance_Test.md)

[← Return to Project Overview](../README.md)
