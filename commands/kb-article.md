---
description: Draft a Heidi knowledge base article from a resolved issue or common question
argument-hint: "<resolved issue or ticket>"
---

# KB Article

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../CONNECTORS.md).
> All articles must follow the heidi-voice skill -- warm, precise, plainspoken. Written for clinicians who are busy and scanning.

Draft a publish-ready knowledge base article from a resolved Heidi support issue, common question, or workaround.

## Usage

```
/kb-article <resolved issue, ticket reference, or topic>
```

Examples:
- `/kb-article How to create a custom SOAP template in Heidi`
- `/kb-article Resolved: session notes disappearing after browser refresh`
- `/kb-article Common question: how to change voice style from Brief to Detailed`
- `/kb-article Known issue: transcription accuracy drops with speakerphone`

## Workflow

### 1. Understand the Source

- **What was the problem?**
- **What was the solution?**
- **Who does this affect?** Plan level, region, specialty
- **How common?** One-off or recurring
- **Article type?** How-to, troubleshooting, FAQ, or known issue

If a ticket reference is provided:
- **~~support platform** (Intercom): full thread, resolution, internal notes
- **~~knowledge base** (Notion): check if similar article already exists
- **~~project tracker** (Linear): related bugs or feature requests

### 2. Compliance Check

Before drafting, verify the article won't:
- Disclose LLM/model information
- Include patient-identifying information
- Provide medical advice
- Reference internal technical architecture

### 3. Draft the Article

Use the article templates and writing rules from the **knowledge-management** skill. Categorize using Heidi's product areas (Transcription & Notes, Templates, Integrations, Teams & Enterprise, Billing & Account).

```
## KB Article Draft

**Title:** [Searchable, specific -- use the words a clinician would type]
**Type:** [How-to / Troubleshooting / FAQ / Known Issue]
**Category:** [Heidi product area]
**Tags:** [Searchable tags]
**Audience:** [All users / Team admins / Enterprise]

---

[Full article content using heidi-voice]

---

### Publishing Notes
- **Source:** [Ticket #, conversation, or discussion]
- **Existing articles to update:** [If overlapping content]
- **Review needed from:** [SME or team]
- **Compliance review:** [Yes/No]
```

### 4. Offer Next Steps

- "Want me to check if a similar article already exists?"
- "Should I adjust the depth for a different audience?"
- "Want me to tag the original conversation for product feedback per the [Tagging SOP](https://www.notion.so/303ca630286e81f597f4ebb59d4ed7c6)?"
