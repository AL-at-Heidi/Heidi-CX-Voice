---
description: Package a Heidi support escalation with full context for the right team
argument-hint: "<issue summary> [customer name]"
---

# Escalate

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../CONNECTORS.md).
> Always apply the heidi-voice and compliance-check skills. Compliance escalations bypass normal tiers.

Package a support issue into a structured escalation brief, routed to the correct Heidi team using the appropriate SOP.

## Usage

```
/escalate <issue description> [customer name or account]
```

Examples:
- `/escalate Transcription quality issue affecting 5 clinicians at Greenfield Medical`
- `/escalate Best Practice integration sync failing for all Practice tier users`
- `/escalate Customer threatening to churn over missing audit log feature`
- `/escalate Formal complaint about data handling from a UK GP`
- `/escalate Customer asking about training data usage -- needs compliance review`

## Workflow

### 1. Understand the Issue

- **What's broken or needed**
- **Who's affected**: specific clinician(s), practice, region
- **How long**: when did this start? How long has the customer been waiting?
- **What's been tried**
- **Why escalate now**
- **Compliance flags**: if this involves privacy, security, legal, complaints, or LLMs, route to compliance immediately

Use the escalation criteria from the **escalation** skill to confirm this warrants escalation.

### 2. Gather Context

- **~~support platform** (Intercom): related tickets, timeline, troubleshooting done
- **~~project tracker** (Linear): related bugs, feature requests, engineering status
- **~~chat** (Slack): internal discussions, similar reports, active incidents
- **~~knowledge base** (Notion): relevant SOPs, known issues, workarounds
- **~~meeting notes** (Granola): previous discussions about this customer

### 3. Determine Target and SOP

Use the escalation targets table from the **escalation** skill to pick the right team and fetch the corresponding SOP from Notion.

### 4. Generate Escalation Brief

Using the format from the **escalation** skill. Include:
- Severity, target team, impact assessment
- Region (important for data residency)
- Reproduction steps for bugs (with Linear required fields per the [Technical Escalation SOP](https://www.notion.so/216ca630286e8061bd2efb8630358de0))
- Customer communication status
- Specific ask and deadline

### 5. Offer Next Steps

- "Want me to post this in the relevant ~~chat channel?"
- "Should I create a ~~project tracker ticket in Linear?"
- "Should I update the customer with an interim response using /draft-response?"
- "Want me to look up the conversation first with /conversation-lookup?"
