# 🎓 Academic Operations Hub

### Integrated Academic Administration, Process Automation and AI-Assisted Operations

**Elizabeth Dunphy | December 2026**

## 📌 Project Overview

The Academic Operations Hub is an integrated operational management solution designed to support the administration and coordination of academic programmes.

The project demonstrates how Microsoft 365, process automation, business intelligence and artificial intelligence can be combined to reduce manual administration, improve operational visibility and support informed decision-making.

It is an independent proof of concept developed using simulated academic data.

![Academic Operations Hub](09_Screenshots/01_Academic_Operations_Hub.png)

*SharePoint operational workspace — academic year 2027/28.*


## 🔍 1. Operational Context

Academic operations teams manage a wide range of interconnected activities, including student administration, staff recruitment, teaching schedules, training, room allocation and finance submissions.

When these activities are managed across separate spreadsheets, emails and documents, it can be difficult to:

- Maintain a consistent source of information.
- Identify staffing shortfalls and outstanding actions.
- Coordinate recruitment and staff availability.
- Monitor teaching delivery and training requirements.
- Produce timely management reports.
- Maintain visibility across multiple academic programmes.


## 🎯 2. Project Objectives

The objective was to design and develop a centralised operational workspace that would bring these activities together.

The solution needed to be accessible to operational staff, reduce repetitive administration and provide clear visibility of operational performance without significant additional technology expenditure.

## ⚙️ 3. Solution Design and Implementation

### 📋 Requirements and Solution Design

Defined the business and functional requirements, operational processes, data relationships and system architecture.

Synthetic datasets were developed with AI assistance, prepared in Excel and converted to CSV for initial ingestion into SharePoint.

[View project documentation](01_Documentation/) | [View data preparation](02_Data/)

### 🗂️ Centralised Operational Management

Developed a SharePoint-based workspace containing 15 structured operational registers covering:

- Programmes, modules and students.
- Academic and operational staff.
- Teaching schedules and rooms.
- Operational tasks.
- Recruitment and staff availability.
- Training and teaching delivery.
- Teaching payments and finance submissions.

[View SharePoint implementation](03_SharePoint/)

### 🔐 Data Integrity and Governance

Reviewed the 15 SharePoint registers and used PowerShell to check and strengthen record identifiers, lookup relationships and version history.

- Mandatory and unique record identifiers across all 15 lists.
- Restricted deletion across all 26 lookup relationships.
- Review of existing SharePoint access permissions.
- Repeatable data quality checks for duplicate invitations, timetable conflicts, training readiness, recruitment responses and simulated payments.

The data quality check is run on demand and reports exceptions for coordinator review without changing operational records.

[View governance documentation](01_Documentation/Academic_Operations_Hub_Data_Integrity_and_Governance_v1.1.docx) | [View data quality script](03_SharePoint/Academic_Hub_Data_Quality_Check.ps1) | [View testing evidence](08_Testing/Data_Integrity_and_Governance_Test.md)

### 🔄 Process Automation

Implemented a recruitment invitation workflow using Power Automate and Outlook.

Microsoft Forms supports structured information collection across four operational areas:

- Recruitment and availability.
- Academic staff training.
- Teaching delivery confirmation.
- Teaching session change requests.

[View Power Automate workflow](04_Power_Automate/01_Recruitment_Invitation_Workflow.png) | [View Microsoft Forms](05_Microsoft_Forms/)

### 📊 Business Intelligence

Developed six Power BI reporting pages covering academic activity, operational performance, recruitment, teaching delivery and simulated finance submissions.

![Power BI Operational Overview](06_Power_BI/Operations-Hub-Overview.png)

*Academic operations overview showing programme activity, student registration and operational task status.*

| Report | Dashboard |
|---|---|
| Overview | [View dashboard](06_Power_BI/Operations-Hub-Overview.png) |
| Programmes & Students | [View dashboard](06_Power_BI/Operations-Hub-Programmes-and-Students.png) |
| Teaching & Rooms | [View dashboard](06_Power_BI/Operations-Hub-Teaching-and-Rooms.png) |
| Recruitment & Training | [View dashboard](06_Power_BI/Operations-Hub-Recruitment-and-Training.png) |
| Operational Tasks | [View dashboard](06_Power_BI/Operations-Hub-Operational-Tasks.png) |
| Delivery & Finance Submissions | [View dashboard](06_Power_BI/Operations-Hub-Delivery-and-Finance.png) |

[View reporting documentation](06_Power_BI/)

### 📑 Live Operational Reporting

Configured six direct reporting links within SharePoint, allowing coordinators to access filtered operational records without requiring AI or a Power BI dashboard refresh.

The reports cover:

- Staffing shortfalls.
- Outstanding tasks.
- Teaching allocation gaps.
- Outstanding training.
- Pending payments.
- Room availability.

### 🤖 AI-Assisted Operations

Introduced an interactive AI Operations Assistant using ChatGPT and an authorised SharePoint connection.

The assistant supports:

- Identification of staffing shortfalls.
- Review of teaching allocation gaps.
- Identification of operational risks.
- Prioritisation of outstanding actions.
- Preparation of management briefings.

The AI assistant operates as a decision-support tool with authorised access. Its instructions require review of source records, clear separation of findings and recommendations, and no autonomous record updates or communications. Operational decisions remain with the coordinator.

[View AI assistant configuration](07_AI_Operations_Assistant/) | [View assistant instructions](07_AI_Operations_Assistant/Assistant_Instructions.md)


## ✅ 4. Project Outcomes

The completed prototype provides a central operational workspace combining structured data, process automation, live reporting, business intelligence and AI-assisted analysis.

### Demonstration Dataset

| Operational indicator | Volume |
|---|---:|
| Academic programmes | 3 |
| Students | 300 |
| Academic staff | 28 |
| Operational staff | 5 |
| Rooms | 19 |
| Teaching sessions | 57 |
| Operational tasks | 90 |
| Recruitment campaigns | 12 |
| SharePoint operational registers | 15 |
| Records reviewed in data integrity assessment | 965 |
| Power BI reporting pages | 6 |
| Live operational report links | 6 |

### AI Functional Test

Analysis of the connected SharePoint data identified:

- Six recruitment campaigns with staffing shortfalls.
- Nine outstanding staffing requirements.
- One unallocated teaching session.
- 42 outstanding operational tasks, including four blocked tasks.
- Potential teaching allocation conflicts.

The assistant generated recommendations for coordinator review without modifying operational records.

A particularly useful finding was that a recruitment campaign exceeding its staffing target still contained an unallocated teaching session and a staff scheduling conflict. This demonstrated the value of reviewing information across multiple operational registers.

[View AI functional test report (PDF)](08_Testing/AI_Assistant_Functional_Test_Public.pdf)

### Data Quality Test

The PowerShell check successfully reviewed 397 records across six operational registers and identified nine exceptions, including two campaign response discrepancies, two response-date issues, a room and a staff allocation conflict, and three training readiness issues. No duplicate invitations or payment calculation discrepancies were reported by the selected checks.

[View data integrity and governance test](08_Testing/Data_Integrity_and_Governance_Test.md)

### Operational Benefits

The prototype demonstrates the potential to improve:

- Operational visibility.
- Information consistency.
- Recruitment coordination.
- Exception management.
- Management reporting.
- Evidence-based decision-making.

These benefits are demonstrated through prototype functionality rather than measured production outcomes.

## 🏗️ Solution Architecture

The solution consists of five interconnected layers.

| Layer | Function |
|---|---|
| Data | Excel, CSV and structured SharePoint lists |
| Operational | Centralised SharePoint workspace |
| Automation | Power Automate, Outlook and Microsoft Forms |
| Reporting | Power BI and filtered SharePoint views |
| AI | Interactive operational analysis through ChatGPT |

```mermaid
flowchart TD
    A[Excel Source Data] --> B[CSV Import Files]
    B --> C[SharePoint Operational Registers]
    C --> D[Academic Operations Hub]
    C --> E[Power Automate]
    E --> F[Outlook Communications]
    G[Microsoft Forms] --> H[Coordinator Review]
    H --> C
    C --> I[Power BI Reporting]
    C --> J[Live Operational Reports]
    C --> K[AI Operations Assistant]
    I --> L[Operational Decision Support]
    J --> L
    K --> L
    L --> M[Human Review and Approval]
```

SharePoint acts as the central operational data source. Reporting and AI-assisted analysis provide different methods of reviewing operational information.

## 🛠️ Technology

| Technology | Purpose |
|---|---|
| SharePoint Online | Central workspace and operational registers |
| Microsoft Forms | Structured operational information collection |
| Power Automate | Process automation |
| Microsoft Outlook | Recruitment communications |
| Power BI | Business intelligence and reporting |
| PowerShell | Configuration, bulk administration and data quality checks |
| Excel and CSV | Data preparation and initial population |
| ChatGPT | AI-assisted operational analysis |

## 📁 Repository Structure

| Folder | Contents |
|---|---|
| [📋 01_Documentation](01_Documentation/) | Requirements, architecture, workflows, SOP and governance |
| [📊 02_Data](02_Data/) | Synthetic source datasets and CSV import files |
| [🗂️ 03_SharePoint](03_SharePoint/) | Operational workspace configuration and data quality script |
| [🔄 04_Power_Automate](04_Power_Automate/) | Recruitment invitation workflow |
| [📝 05_Microsoft_Forms](05_Microsoft_Forms/) | Operational forms and availability collection |
| [📈 06_Power_BI](06_Power_BI/) | Six analytical reporting dashboards |
| [🤖 07_AI_Operations_Assistant](07_AI_Operations_Assistant/) | AI implementation, instructions and governance |
| [🧪 08_Testing](08_Testing/) | Functional testing and validation evidence |
| [🖥️ 09_Screenshots](09_Screenshots/) | Academic Operations Hub homepage |

## 📚 Project Documentation

The project is supported by four formal documents.

| Document | Purpose |
|---|---|
| [Business and Functional Requirements](01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx) | Business objectives, project scope, requirements and acceptance criteria |
| [System Architecture and Workflows](01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx) | Data relationships, system architecture, workflows, reporting and AI integration |
| [Standard Operating Procedure](01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx) | Operational guidance and system procedures |
| [Data Integrity, Data Governance and AI Governance](01_Documentation/Academic_Operations_Hub_Data_Integrity_and_Governance_v1.1.docx) | Data integrity controls, SharePoint access, AI oversight and data quality review |

Supporting evidence includes system screenshots, workflow configurations, reporting outputs and functional testing.

Individual repository sections reference the relevant design documentation to maintain traceability between requirements, implementation and validation.

## 🧪 Testing and Validation

Functional testing included:

- SharePoint navigation and dashboard access.
- Recruitment communications and availability workflow testing, as confirmed by the project owner.
- Power BI reporting and data refresh.
- AI-assisted analysis of connected SharePoint records.
- Data integrity settings and PowerShell data quality checks.

The six live operational report links have been configured. Individual link validation and a full automation audit remain outside the completed testing scope.

The AI functional test documents both the initial connection limitation and subsequent successful retrieval and analysis of SharePoint records.

[View testing documentation and evidence](08_Testing/)

## 🔐 Limitations and Governance

The solution is a portfolio prototype using simulated data. It is not a production academic management system.

The AI assistant requires an authorised ChatGPT account with SharePoint connected. It is launched separately from SharePoint. Its instructions prohibit autonomous operational actions; no technical restriction of the connector's write permissions is claimed. Automatic activation of the saved skill has not been verified.

Power BI access is subject to licensing and permissions. The dashboard preview displayed within SharePoint is static.

Teaching payment records are simulated. No actual payments are processed.

The SharePoint group permissions were reviewed for this prototype. Production deployment would require further security, privacy, licensing and operational validation.

Public project evidence excludes private connection details and personal contact information.

## 💡 Skills Demonstrated

- Academic operations and programme coordination.
- Business analysis and requirements definition.
- Process design and improvement.
- Data architecture and management.
- Microsoft 365 administration.
- Workflow automation.
- Business intelligence and reporting.
- AI integration and decision support.
- Operational governance.
- Testing and technical documentation.

## 👤 Author

**Elizabeth Dunphy**

[Professional Portfolio](https://elizadunphy.github.io/)
