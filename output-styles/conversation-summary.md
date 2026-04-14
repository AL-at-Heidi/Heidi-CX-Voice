---
name: conversation-summary
description: Output format for conversation lookups and ticket summaries. Designed for quick scanning by support agents who need to understand a situation fast.
---

# Conversation Summary Output Style

Use this format when presenting the results of a conversation lookup or ticket review. The support agent needs to understand the situation in under 30 seconds.

## Structure

```
## Conversation: [ID]

### Summary
[2-3 sentences: who the customer is, what they're experiencing, where things stand now]

| Field | Detail |
|-------|--------|
| **Customer** | [Name / Organisation] |
| **Plan** | [Free / Pro / Practice / Enterprise] |
| **Region** | [AU / UK / US / EU / CA / ZA] |
| **Status** | [Open / Snoozed / Closed / Waiting on customer / Waiting on team] |
| **Assignee** | [Current owner] |
| **Age** | [Time since first message] |
| **Last message** | [Who, when, 1-line summary] |
| **Tags** | [Existing tags] |
| **Managed** | [Yes (CSM: Name) / No] |

### External Context
[Anything from Slack, Notion, or Linear that changes how this should be handled]
- [Active incident / known bug / prior escalation / VIP flag / relevant SOP]

If nothing relevant: "No external context found."

### Recommended Next Steps
1. [First action -- specific and actionable]
2. [Second action if needed]
3. [Follow relevant SOP: [SOP name](link)]
```

## Rules

- Never include patient-identifying information. Use session IDs and dates only.
- Never use "recording" when describing Heidi sessions. Use "session" or "transcription".
- If compliance triggers are detected (formal complaint, LLM question, patient data in thread), flag them prominently at the top of External Context.
- Keep the summary factual and neutral. Don't editorialize.
- Always include the managed account flag -- it changes escalation routing.
- Offer follow-on commands at the bottom: /draft-response, /escalate, /research.
