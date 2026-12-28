## Project Disclaimer

This project is an independent proof of concept developed for professional development and portfolio purposes. All operational data, documents, procedures and workflows are fictional or generalised. The project does not represent the internal systems, policies or operational practices of any specific institution.


# 🎓 Academic Operations Hub

### Academic administration, reporting and AI-assisted operations

**Elizabeth Dunphy | December 2026**


## 📌 Project Overview

The Academic Operations Hub is a prototype developed to support the coordination and administration of academic programmes. It brings programme information, student records, staff recruitment, teaching schedules, training, operational tasks and teaching payments into one SharePoint workspace.

The project demonstrates how Microsoft 365, process automation, reporting and AI can support day-to-day academic operations. All data is simulated.

![Academic Operations Hub](09_Screenshots/01_Academic_Operations_Hub.png)

*SharePoint operational workspace — academic year 2027/28.*


## 📋 Business Requirements

Academic administration often involves managing information across spreadsheets, emails and separate systems. The aim was to create a central workspace that would help coordinators maintain accurate records, reduce repetitive administration, monitor outstanding actions and produce useful management reports.


## ⚙️ Solution and Implementation

- **SharePoint:** Designed and populated 15 linked operational registers. Source data was prepared in Excel and CSV.
- **Power Automate and Microsoft Forms:** Implemented a recruitment invitation workflow with Outlook and forms for staff availability, training, teaching delivery confirmation and session change requests.
- **Power BI:** Developed six reporting pages covering programmes, students, teaching, rooms, recruitment, training, tasks and simulated payments.
- **Operational reporting:** Configured six live SharePoint reporting views for issues such as staffing shortfalls, outstanding tasks and room availability.
- **AI Operations Assistant:** Used ChatGPT with an authorised SharePoint connection to review operational records, identify gaps and recommend actions for coordinator review.

[SharePoint](03_SharePoint/) | [Power Automate](04_Power_Automate/) | [Microsoft Forms](05_Microsoft_Forms/) | [Power BI](06_Power_BI/) | [AI Operations Assistant](07_AI_Operations_Assistant/)

![Power BI Operational Overview](06_Power_BI/Operations-Hub-Overview.png)

*Power BI overview of academic activity and operational task status.*

The other five reporting pages are available in the [Power BI folder](06_Power_BI/).


## 🔐 Data Integrity, Data Governance and AI Governance

Data integrity was reviewed across 965 records in the 15 SharePoint registers. The following controls were verified:

- Mandatory and unique record identifiers and version history across all 15 lists.
- Protection against deletion of referenced records across 26 lookup relationships.
- Required programme and module links where needed, while allowing staff and room allocations to remain incomplete during planning.

SharePoint access was reviewed, including the Owners, Members and Visitors groups. A PowerShell script was developed to identify data quality issues without changing records.

The AI assistant operates as a decision-support tool. Its instructions require authorised access, references to source records and a clear distinction between findings and recommendations. Decisions and record changes remain with the coordinator, who must verify the findings. The instructions prohibit autonomous updates, communications and workflow initiation.

[Governance documentation](01_Documentation/Academic_Operations_Hub_Data_Integrity_and_Governance_v1.1.docx) | [PowerShell data quality script](03_SharePoint/Academic_Hub_Data_Quality_Check.ps1) | [AI assistant instructions](07_AI_Operations_Assistant/Assistant_Instructions.md)


## 🧪 Testing and Results

The demonstration covers three academic programmes, 300 students, 28 academic staff, 57 teaching sessions, 90 operational tasks and 12 recruitment campaigns.

- **Data quality test:** PowerShell checked 397 records across six registers and reported nine exceptions, including recruitment response discrepancies, timetable conflicts and outstanding training readiness. No records were changed.
- **AI functional test:** Identified six recruitment campaigns with staffing shortfalls, nine outstanding staffing places, one unallocated teaching session and 42 outstanding operational tasks, including four blocked tasks. It also highlighted potential scheduling conflicts.

The tests demonstrate how operational issues can be identified and reviewed using connected data. The prototype is not a production system and does not process real payments. Further validation would be needed for multi-user access, automation controls, AI connector permissions and production deployment.

[Data integrity and governance test](08_Testing/Data_Integrity_and_Governance_Test.md) | [AI functional test report (PDF)](08_Testing/AI_Assistant_Functional_Test_Public.pdf)


## 🛠️ Technologies Used

Microsoft SharePoint, Power Automate, Microsoft Forms, Outlook, Power BI, PowerShell, Excel, CSV and ChatGPT.


## 🛠️ Supporting Documentation

| Document | Description |
|---|---|
| [Business and Functional Requirements](01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx) | Scope, requirements and acceptance criteria |
| [System Architecture and Workflows](01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx) | Data relationships, workflows and reporting |
| [Standard Operating Procedure](01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx) | Guidance for operating the Hub |
| [Data Integrity, Data Governance and AI Governance](01_Documentation/Academic_Operations_Hub_Data_Integrity_and_Governance_v1.1.docx) | Data controls, access permissions and human oversight |


[Source datasets](02_Data/) | [Testing evidence](08_Testing/) | [Project documentation](01_Documentation/)



**Elizabeth Dunphy** | [Professional Portfolio](https://elizadunphy.github.io/)
