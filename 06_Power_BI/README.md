# 📊 Power BI Reporting

## 1. Purpose

Power BI provides analytical reporting across the Academic Operations Hub, supporting operational monitoring, exception management and management decision-making.

## 2. Report Pages

| Report Page | Operational Focus |
|---|---|
| Overview | Key performance indicators and operational activity |
| Programmes & Students | Programme activity and student registration |
| Teaching & Rooms | Teaching schedules and resource allocation |
| Recruitment & Training | Staffing requirements and training readiness |
| Operational Tasks | Task status and outstanding actions |
| Delivery & Finance Submissions | Verified teaching delivery and simulated finance records |

## 3. Reporting Baseline

The demonstration covers the 2027/28 academic year, Semester 1.

| Indicator | Value |
|---|---:|
| Academic programmes | 3 |
| Students | 300 |
| Registered students | 288 |
| Registration rate | 96% |
| Academic staff | 28 |
| Teaching sessions | 57 |
| Outstanding operational tasks | 42 |
| Completed teaching delivery records | 56 |
| Simulated teaching payments | €3,540 |

## 4. Reporting Architecture

SharePoint lists provide the operational data source for the Power BI reporting model.

The SharePoint homepage displays a static dashboard preview linked to the interactive Power BI report.

Six separate live operational report links provide direct access to filtered SharePoint records without requiring a Power BI refresh.

## 5. Licensing and Limitations

The prototype uses Power BI Free.

The dashboard preview requires manual replacement when updated. Interactive report access is subject to permissions and licensing.

Scheduled refresh and multi-user report distribution have not been validated.

## 6. Related Documentation

- [Business and Functional Requirements](../01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx)
- [System Architecture and Workflows](../01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx)
- [Standard Operating Procedure](../01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx)
- [Project Data](../02_Data/README.md)
- [SharePoint Configuration](../03_SharePoint/README.md)

## 🔐 Data Governance

All reporting relates to simulated academic operations. No actual financial transactions are processed.

Private report URLs, account information and personal contact details are excluded from public project evidence.

[← Return to Project Overview](../README.md)
