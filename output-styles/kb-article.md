---
name: kb-article
description: Output format for knowledge base articles published to Heidi's Help Centre. Optimized for clinician search behavior and scannability.
---

# Knowledge Base Article Output Style

Use this format when creating articles for Heidi's support knowledge base. Articles are read by busy clinicians who are scanning, not reading. Every word must earn its place.

## Title Rules

- Use the exact words a clinician would type into search
- Start with "How to..." for how-to articles
- Start with the symptom for troubleshooting articles ("Notes not generating after session")
- Include exact error messages if applicable
- No internal jargon -- clinician language only

## Structure by Type

### How-to
```
# How to [accomplish task]

[1-2 sentences: what this covers and when you'd use it]

## Before you start
- [Prerequisites -- keep to essentials]

## Steps
### 1. [Action verb -- imperative]
[Clear instruction. One action per step.]

### 2. [Action verb]
[Instruction]

## Check it worked
[How to confirm success -- observable outcome]

## Common issues
- **[Issue]**: [Fix in one line]
```

### Troubleshooting
```
# [Problem -- what the clinician sees, not what's technically wrong]

## What's happening
- [Observable symptoms -- bullet points]

## Why this happens
[1-2 sentences. Non-jargon. No internal architecture.]

## How to fix it
### Option 1: [Primary fix -- most likely to work]
[Steps]

### Option 2: [If Option 1 doesn't work]
[Steps]

## How to prevent this
[Tips -- brief]

## Still stuck?
Reach out to us at support and we'll sort it out.
```

### FAQ
```
# [Question -- in the clinician's words]

[Direct answer -- 1-3 sentences. Bottom line first.]

## Details
[Additional context only if needed. Skip if the answer is complete above.]
```

### Known Issue
```
# [Known Issue]: [Brief description of the symptom]

**Status:** [Investigating / Workaround Available / Fix In Progress / Resolved]
**Affected:** [Who and what -- specific]
**Last updated:** [Date]

## What's happening
[Symptoms -- observable, not technical]

## Workaround
[Steps, or "No workaround currently available. We're prioritising a fix."]

## Fix timeline
[Honest expectation or current status]
```

## Writing Rules

- Use "Heidi" not "Heidi AI" or "Heidi Health"
- Never use "recording" or "record" when referring to Heidi capturing audio. Use "session" or "transcription".
- Don't anthropomorphise: "Heidi is designed to..." not "Heidi understands..."
- Short paragraphs: 2-4 sentences max
- One idea per section
- Include exact error messages -- clinicians copy-paste into search
- No em dashes or Oxford commas
- Active voice throughout
