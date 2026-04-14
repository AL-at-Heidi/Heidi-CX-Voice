---
description: Research a Heidi customer question or issue across all connected sources
argument-hint: "<question or topic>"
---

# Research

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../CONNECTORS.md).
> Always apply the heidi-voice and compliance-check skills.

Multi-source research on a customer question, product topic, or account context. Synthesizes findings with attribution and confidence scoring.

## Usage

```
/research <question or topic>
```

Examples:
- `/research Does Heidi support Best Practice integration?`
- `/research What's the current status of the transcription quality issues reported this week?`
- `/research What did we tell Dr. Chen last time about data residency in the UK?`
- `/research How do voice styles affect note detail level?`

## Workflow

### 1. Parse the Research Request

Identify the type:
- **Customer question**: needs an answer (e.g. "Does Heidi support custom SOAP templates?")
- **Issue investigation**: background on a problem (e.g. "Has this transcription bug been reported?")
- **Account context**: history with a customer (e.g. "What's our relationship with this practice?")
- **Product/workflow**: how Heidi works (e.g. "How does the 3-stage note generation flow work?")

**Compliance check**: If the question touches LLMs, patient data, audio, training data, or privacy -- flag immediately.

### 2. Search Available Sources

Search in priority order per the **customer-research** skill source tiers:

1. ~~knowledge base (Notion): SOPs, help articles, compliance docs, product knowledge
2. ~~support platform (Intercom): previous resolutions, known issues, conversation history
3. ~~project tracker (Linear): bug reports, feature requests, engineering status
4. ~~chat (Slack): team discussions, incident channels, guidance from engineering/product
5. ~~meeting notes (Granola): previous discussions and commitments from calls

Reference the relevant Heidi SOP or resource page where applicable (see the resource table in the **customer-research** skill).

### 3. Synthesize Findings

```
## Research: [Question/Topic]

### Answer
[Clear, direct answer -- bottom line first]

**Confidence:** [High / Medium / Low]
[What drives the confidence level]

### Key Findings

**From [Source 1]:**
- [Finding]

**From [Source 2]:**
- [Finding]

### Context & Nuance
[Caveats, regional differences, compliance considerations]

### Sources
1. [Source name/link] -- [what it contributed]

### Gaps & Unknowns
- [What couldn't be confirmed]
- [Who to verify with]

### Recommended Next Steps
- [Action if answer goes to customer]
- [Whether compliance review needed]
- [Relevant SOP to follow]
```

### 4. If Sources Are Insufficient

- Be transparent: "This answer is based on [X] only -- verify before sharing with the customer."
- Suggest who to ask: "I recommend checking with [team/person]."
- Offer to search differently: "Want me to check specific Slack channels or Notion pages?"

### 5. Customer-Facing Considerations

If the research is to answer a customer:
- Flag compliance-sensitive topics (LLMs, data, privacy)
- Note if the answer differs from what was previously communicated
- Offer: "Want me to draft the response with /draft-response?"
- Offer: "Should I save these findings to the knowledge base with /kb-article?"
