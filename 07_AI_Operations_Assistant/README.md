# 🤖 AI Operations Assistant

## 1. Purpose

The AI Operations Assistant demonstrates how artificial intelligence can support academic operations through conversational analysis, exception identification and management decision support.

Unlike predefined SharePoint reports, the assistant can interpret operational questions, analyse information across multiple registers and recommend prioritised actions.

## 2. Implementation

The assistant uses ChatGPT with an authorised SharePoint connection.

A dedicated AI Operations Assistant section on the SharePoint homepage provides access to ChatGPT, where the coordinator can submit operational queries.

A reusable Academic Operations Assistant skill was also configured to provide consistent instructions for operational analysis.

## 3. Operational Workflow

```mermaid
flowchart TD
    A[Academic Operations Hub] --> B[Launch AI Assistant]
    B --> C[Coordinator submits operational query]
    C --> D[ChatGPT SharePoint connection]
    D --> E[Retrieve relevant operational records]
    E --> F[Analyse exceptions and risks]
    F --> G[Generate prioritised recommendations]
    G --> H[Coordinator review and decision]
```

## 4. Example Operational Queries

- Identify recruitment campaigns with staffing shortfalls.
- Review unallocated teaching sessions.
- Identify blocked and outstanding operational tasks.
- Review potential teaching allocation conflicts.
- Recommend priority actions across academic programmes.
- Prepare an operational management briefing.

## 5. Functional Test Results

Analysis of connected SharePoint records identified:

| Operational exception | Finding |
|---|---:|
| Recruitment campaigns reviewed | 12 |
| Campaigns with staffing shortfalls | 6 |
| Outstanding staffing requirements | 9 |
| Unallocated teaching sessions | 1 |
| Outstanding operational tasks | 42 |
| Blocked operational tasks | 4 |

The assistant also identified potential teaching allocation conflicts and generated recommendations for coordinator review.

No operational records were modified during the analysis.

## 6. Reporting and AI Decision Support

| Reporting Method | Purpose |
|---|---|
| SharePoint live reports | Direct access to predefined operational exceptions |
| Power BI | Visual reporting, trends and performance indicators |
| AI Operations Assistant | Flexible analysis, cross-register interpretation and recommendations |

The AI assistant complements existing reporting tools rather than replacing them.

## 7. AI Governance and Human Oversight

- An authorised ChatGPT account and SharePoint connection are required.
- The assistant is launched separately from SharePoint.
- Automatic activation of the saved assistant skill has not been verified.
- Live data retrieval was successfully demonstrated when the SharePoint site was explicitly identified.
- Use only relevant simulated records and authorised accounts.
- The assistant references source record IDs, distinguishes findings from recommendations and avoids inventing missing information.
- AI-generated findings require verification against source records.
- The assistant instructions prohibit autonomous decisions, emails, record updates and workflow initiation. The coordinator remains responsible for operational decisions.
- These are operating instructions for the prototype, not a verified technical restriction on connector write permissions.
- If access or retrieval is incomplete, report the limitation and use SharePoint reports for review.
- Production implementation would require organisational approval, security and data protection assessment.

## 8. Related Documentation

- [Business and Functional Requirements](../01_Documentation/Academic_Operations_Hub_Requirements_v1.1.docx)
- [System Architecture and Workflows](../01_Documentation/Academic_Operations_Hub_Architecture_and_Workflows_v1.1.docx)
- [Standard Operating Procedure](../01_Documentation/Academic_Operations_Hub_SOP_v1.1.docx)
- [SharePoint Configuration](../03_SharePoint/README.md)
- [Power BI Reporting](../06_Power_BI/README.md)

[← Return to Project Overview](../README.md)
