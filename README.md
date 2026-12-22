# 🎓 Academic Operations Hub

### Integrated Academic Administration, Process Automation and AI-Assisted Operations

**Elizabeth Dunphy | December 2026**

## 📌 Project Overview

The Academic Operations Hub is an integrated operational management solution designed to support the administration and coordination of academic programmes.

The project demonstrates how Microsoft 365, process automation, business intelligence and artificial intelligence can be combined to reduce manual administration, improve operational visibility and support informed decision-making.

It is an independent proof of concept developed using simulated academic data.

## 🔍 1. Situation

Academic operations teams manage a wide range of interconnected activities, including student administration, staff recruitment, teaching schedules, training, room allocation and finance submissions.

When these activities are managed across separate spreadsheets, emails and documents, it can be difficult to:

- Maintain a consistent source of information.
- Identify staffing shortfalls and outstanding actions.
- Coordinate recruitment and staff availability.
- Monitor teaching delivery and training requirements.
- Produce timely management reports.
- Maintain visibility across multiple academic programmes.

## 🎯 2. Task

The objective was to design and develop a centralised operational workspace that would bring these activities together.

The solution needed to be accessible to operational staff, reduce repetitive administration and provide clear visibility of operational performance without significant additional technology expenditure.

## ⚙️ 3. Action

### 📋 Requirements and Solution Design

Defined the business and functional requirements, operational processes, data relationships and system architecture.

### 🗂️ Centralised Operational Management

Developed a SharePoint-based workspace containing 15 structured operational registers covering:

- Programmes, modules and students.
- Academic and operational staff.
- Teaching schedules and rooms.
- Operational tasks.
- Recruitment and staff availability.
- Training and teaching delivery.
- Teaching payments and finance submissions.

### 🔄 Process Automation

Implemented a recruitment communication workflow using Power Automate, Outlook and Microsoft Forms to support staff invitations and availability collection.

### 📊 Business Intelligence

Developed six Power BI reporting pages:

- Overview.
- Programmes & Students.
- Teaching & Rooms.
- Recruitment & Training.
- Operational Tasks.
- Delivery & Finance Submissions.

### 📑 Live Operational Reporting

Configured six direct reporting links within SharePoint, allowing coordinators to access filtered operational records without requiring AI or a Power BI dashboard refresh.

These reports cover recruitment, operational tasks, teaching allocation, staff training, finance and room management.

### 🤖 AI-Assisted Operations

Introduced an interactive AI Operations Assistant using ChatGPT and an authorised SharePoint connection.

The assistant supports:

- Identification of staffing shortfalls.
- Review of teaching allocation gaps.
- Identification of operational risks.
- Prioritisation of outstanding actions.
- Preparation of management briefings.

The AI assistant operates as a decision-support tool. Operational decisions and record updates remain under human control.

## ✅ 4. Result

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

SharePoint acts as the central operational data source. Reporting and AI-assisted analysis provide different methods of reviewing the operational information.

## 🛠️ Technology

| Technology | Purpose |
|---|---|
| SharePoint Online | Central workspace and operational registers |
| Microsoft Forms | Staff availability collection |
| Power Automate | Process automation |
| Microsoft Outlook | Recruitment communications |
| Power BI | Business intelligence and reporting |
| PowerShell | Configuration and bulk administration |
| Excel and CSV | Data preparation and initial population |
| ChatGPT | AI-assisted operational analysis |

## 🖥️ System Demonstration

The project demonstrates the following operational capabilities:

- Academic Operations Hub homepage.
- Structured operational registers.
- Recruitment and availability workflows.
- Power BI management dashboards.
- Live operational reports.
- AI-assisted operational analysis.

## 📁 Project Documentation

The project is supported by three formal documents:

- Business and Functional Requirements.
- System Architecture and Workflows.
- Standard Operating Procedure.

Supporting evidence includes system screenshots, workflow configurations, reporting outputs and functional testing.

## 🧪 Testing and Validation

Functional testing included:

- SharePoint navigation and dashboard access.
- Recruitment communications and availability workflow testing, as confirmed by the project owner.
- Power BI reporting and data refresh.
- AI-assisted analysis of connected SharePoint records.

The six live operational report links have been configured. Individual link validation and a full automation audit remain outside the completed testing scope.

## 🔐 Limitations and Governance

The solution is a portfolio prototype using simulated data. It is not a production academic management system.

The AI assistant requires an authorised ChatGPT account with SharePoint connected. It is launched separately from SharePoint and does not perform autonomous operational actions. Automatic activation of the saved assistant skill has not been verified.

Power BI access is subject to licensing and permissions. The dashboard preview displayed within SharePoint is static.

Teaching payment records are simulated. No actual payments are processed.

Production deployment would require further security, privacy, licensing and operational validation.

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
