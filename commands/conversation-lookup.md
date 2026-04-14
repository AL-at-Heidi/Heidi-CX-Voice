---
description: Look up an Intercom conversation by ID and get structured next-steps with Slack/Notion context
argument-hint: "<Intercom conversation ID>"
---

# Conversation Lookup

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../CONNECTORS.md).
> Always apply the heidi-voice and compliance-check skills.

Look up an Intercom conversation by ID, cross-reference Slack and Notion for relevant context, and return a structured recommendation. **Read-only -- does not reply to or modify the conversation.**

## Usage

```
/conversation-lookup <Intercom conversation ID>
```

Example:
- `/conversation-lookup 215473803712390`

## Workflow

### 1. Fetch the Conversation

Use ~~support platform (Intercom) to fetch the conversation using the provided ID.

If not found: return a clear error and stop.

### 2. Extract Key Signals

Customer name, issue summary, status, last message, tags, assignee, conversation age.

**Compliance check**: do NOT include patient names or identifying information in output.

### 3. Search Slack and Notion

- **~~chat** (Slack): recent messages about this customer, related incidents, internal guidance
- **~~knowledge base** (Notion): relevant SOPs, known bugs, product updates, escalation guidance, CSM/Account Owner

### 4. Output

```
## Conversation Lookup: [ID]

### Conversation Summary
[2-3 sentences]

- **Customer:** [Name / Org]
- **Status:** [Open / Snoozed / Closed]
- **Assignee:** [Owner]
- **Age:** [Time since first message]
- **Last message:** [Who, when, summary]
- **Tags:** [Existing tags]

### Gotchas / External Context
[Anything from Slack or Notion that changes how this should be handled.
If nothing: "No external context found in Slack or Notion."]

### Recommended Next Steps
1. [Action]
2. [Action]
3. [Action]
[Link to relevant SOP if applicable]
```

### 5. Offer Follow-ons

- "Want me to draft a response with /draft-response?"
- "Should I escalate this with /escalate?"
- "Should I escalate with /escalate?"
