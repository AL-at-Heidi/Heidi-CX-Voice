---
description: Draft a Heidi-voiced customer-facing response. Accepts either a situation description or a raw Intercom conversation ID.
argument-hint: "<situation description or Intercom conversation ID>"
---

# Draft Response

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../CONNECTORS.md).
> Every response MUST follow the heidi-voice and compliance-check skills.

Draft a customer-facing response in Heidi's voice, tailored to the situation, channel, and customer relationship.

## Usage

```
/draft-response <situation description OR Intercom conversation ID>
```

Examples:
- `/draft-response 215473803712390`
- `/draft-response Dr. Smith is asking when their missing session notes will be recovered`
- `/draft-response Customer escalation -- transcription quality has been poor for a week, no resolution`
- `/draft-response Customer asking what AI model Heidi uses`
- `/draft-response Billing error -- customer was charged twice for Pro subscription`

## Workflow

### 0. Detect Input Type

If the input looks like a numeric Intercom conversation ID (a string of digits):
1. Fetch the full conversation from ~~support platform (Intercom) using that ID
2. If the ID is invalid or not found, return a clear error and stop
3. Extract: customer name, issue summary, conversation history, current status, last message, tags, assignee
4. Also search ~~chat (Slack) and ~~knowledge base (Notion) for any context that affects how to respond (active incidents, relevant SOPs, prior internal discussions)
5. Then proceed to Step 1 below using the extracted context

If the input is a description, proceed directly to Step 1.

### 1. Understand the Context

- **Customer**: Who? Look up in ~~support platform if available.
- **Situation**: Question, issue, escalation, bad news, follow-up, positive feedback?
- **Urgency**: How long waiting? Time-sensitive?
- **Channel**: Chat (short, fast) or email (structured, complete)?
- **Emotional state**: Use the tone ladder from heidi-voice.
- **Compliance triggers**: LLMs, patient data, audio, privacy, complaints?

### 2. Research Context

- **~~support platform** (Intercom): prior correspondence, commitments, thread tone
- **~~chat** (Slack): internal discussions, engineering/product guidance
- **~~knowledge base** (Notion): SOPs, help articles, approved compliance responses
- **~~project tracker** (Linear): related tickets, engineering status

Reference the [Support Team Macros](https://www.notion.so/326ca630286e811182e6fbc8b4d3d44f) for starting points on common response types.

### 3. Draft the Response

Apply heidi-voice throughout. Run the quality checks from the **response-drafting** skill before presenting.

```
## Draft Response

**To:** [Customer contact name]
**Re:** [Subject/topic]
**Channel:** [Chat / Email]
**Tone:** [From tone ladder: Crisis / Frustrated / Neutral / Delighted]

---

[Draft response text in Heidi's voice]

---

### Notes (internal -- do not send)
- **Why this approach:** [Rationale]
- **Compliance check:** [Any flags]
- **Things to verify:** [Facts to confirm before sending]
- **Follow-up needed:** [Actions after sending]
- **Relevant SOP:** [Link if applicable]
```

### 4. Offer Iterations

- "Want me to adjust the tone?"
- "Should I make this shorter/longer?"
- "Want a version for a different channel?"
- "Should I draft the internal escalation note too?"
