---
name: conversation-lookup
description: Look up an Intercom conversation by ID and get a structured next-steps recommendation, cross-checked against Slack and Notion for context. Use when you have a conversation ID and need to understand what's going on before acting. This is a read-only lookup -- it does not reply to or modify the conversation.
argument-hint: "<Intercom conversation ID>"
---

# Conversation Lookup

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../../CONNECTORS.md).
> Always apply the heidi-voice and compliance-check skills when presenting findings.

Look up an Intercom conversation by ID, cross-reference Slack and Notion for relevant context, and return a structured recommendation. **This is read-only -- do not reply to or take any action in Intercom.**

## Usage

```
/heidi-support:conversation-lookup <Intercom conversation ID>
```

Example:
- `/heidi-support:conversation-lookup 215473803712390`

## Workflow

### 1. Fetch the Conversation

Use ~~support platform (Intercom) to fetch the full conversation payload using the provided ID.

**If the conversation ID is invalid or not found**, return a clear error and stop:
> "Could not find a conversation with ID [ID]. Please check the ID and try again. You can find conversation IDs in the Intercom URL or conversation details panel."

### 2. Extract Key Signals

From the conversation payload, extract:

- **Customer name** and any account identifiers
- **Issue summary**: what the customer is experiencing (in 1-2 sentences)
- **Current status**: open, snoozed, closed, waiting on customer, waiting on team
- **Last message**: who sent it, when, and a brief summary of what it says
- **Tags and attributes**: any existing Intercom tags, priority labels, or custom attributes
- **Assignee**: who currently owns this conversation
- **Conversation age**: how long since first message

**Compliance check**: If the conversation contains patient names or identifying information, do NOT include those in your output. Reference session IDs and dates only.

### 3. Search Slack for Context

Search ~~chat (Slack) for recent messages referencing:

- The customer's name or organisation
- The issue type or error they're experiencing
- Any related known incidents, outages, or announcements
- Relevant channels: #help-compliance, #support-engineering, #help-integrations, product channels

Look for:
- Active incidents that explain the issue
- Internal discussions about this customer
- Guidance from product/engineering on how to handle similar issues
- Prior escalations related to this customer

### 4. Search Notion for Context

Search ~~knowledge base (Notion) for:

- **SOPs** relevant to the issue type (see the SOP reference lists in the escalation skill)
- **Known bugs** or product updates that match the symptoms
- **Help articles** that could resolve the issue
- **Escalation guidance** for this type of issue
- **Customer account information** (CSM/Account Owner if applicable -- see [SOP: Identifying the CSM](https://www.notion.so/282b4bda89d9460a9a342e6f6532aea2))

### 5. Synthesise and Output

Present findings in this structure:

```
## Conversation Lookup: [Conversation ID]

### Conversation Summary
[2-3 sentence summary: who the customer is, what they're experiencing, current state of the conversation]

- **Customer:** [Name / Organisation]
- **Status:** [Open / Snoozed / Closed / etc.]
- **Assignee:** [Current owner]
- **Age:** [Time since first message]
- **Last message:** [Who, when, brief summary]
- **Tags:** [Any existing tags]

### Gotchas / External Context
[Anything from Slack or Notion that changes how this should be handled.
This could be: an active incident, a known bug, a compliance flag, a VIP account,
a prior escalation, a relevant SOP, or internal guidance.]

If nothing found: "No external context found in Slack or Notion."

### Recommended Next Steps
1. [First action -- specific and actionable]
2. [Second action if needed]
3. [Third action if needed]

[If a specific SOP applies, link it: "Follow the [SOP: Handling Bug Reports](https://www.notion.so/2b1ca630286e80daa4f6caa509136499) for next steps."]
```

### 6. Offer Follow-on Actions

After presenting the lookup:
- "Want me to draft a response with /heidi-support:draft-response?"
- "Should I escalate this with /heidi-support:escalate?"
- "Should I package this as an escalation with /heidi-support:escalate?"
- "Want me to research this issue further with /heidi-support:research?"
