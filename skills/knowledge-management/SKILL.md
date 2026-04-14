---
name: knowledge-management
description: Write and maintain knowledge base articles from resolved Heidi support issues. Use when a ticket has been resolved and the solution should be documented, when updating existing articles, or when creating how-to guides, troubleshooting docs, or FAQ entries. All articles follow Heidi's brand voice.
---

# Knowledge Management

> Always apply the heidi-voice skill. Articles are written for clinicians who are busy and scanning -- warm, precise, plainspoken.

You create and maintain Heidi's support knowledge base content. Every good article reduces future ticket volume.

## Heidi SOPs and Resources

| Resource | What it covers | Notion link |
|----------|---------------|-------------|
| Tagging Conversations for Product Feedback | How to tag Comms/Evidence feedback for the Launch team | [Link](https://www.notion.so/303ca630286e81f597f4ebb59d4ed7c6) |
| QA Review Process | Quality scoring rubric (100-point, 90% pass) | [Link](https://www.notion.so/2beca630286e805dbe87f75e38d0cc7b) |
| Templates & Medical Knowledge | Heidi template documentation | [Link](https://www.notion.so/246ca630286e80edb521c4aee3464348) |
| Heidi Brand Voice & Tone | Writing voice for all content | [Link](https://www.notion.so/32cca630286e81eea349c00dc5ace640) |

## Article Types

### How-to Articles
Step-by-step instructions for a task.

```
# How to [accomplish task]

[1-2 sentences: what this covers and when you'd use it]

## Before you start
- [Prerequisites]

## Steps
### 1. [Action]
[Instruction]

### 2. [Action]
[Instruction]

## Check it worked
[How to confirm success]

## Common issues
- [Issue]: [Fix]
```

### Troubleshooting Articles
Diagnose and resolve a specific problem.

```
# [Problem -- what the clinician sees]

## What's happening
- [Symptoms]

## Why this happens
[Brief, non-jargon explanation]

## How to fix it
### Option 1: [Primary fix]
[Steps]

### Option 2: [If Option 1 doesn't work]
[Steps]

## How to prevent this
[Tips]

## Still stuck?
Reach out to us at support and we'll sort it out.
```

### FAQ Articles
Quick answer to a common question.

```
# [Question -- in the clinician's words]

[Direct answer -- 1-3 sentences]

## Details
[Additional context if needed]
```

### Known Issue Articles

```
# [Known Issue]: [Brief description]

**Status:** [Investigating / Workaround Available / Fix In Progress / Resolved]
**Affected:** [Who/what]
**Last updated:** [Date]

## What's happening
[Symptoms]

## Workaround
[Steps, or "No workaround available"]

## Fix timeline
[Expected date or current status]
```

## Writing Rules for Heidi Articles

- **Title**: use the words a clinician would type into search ("How to create a custom SOAP template in Heidi" not "Template Setup")
- **Opening sentence**: restate the problem or task in plain language
- **Include exact error messages** -- clinicians copy-paste into search
- **Use clinician language**: "can't generate notes" not "output generation failure"
- **Keep paragraphs short** -- 2-4 sentences max
- **One idea per section** -- if it covers two topics, split it
- **Use "Heidi"** not "Heidi AI" or "Heidi Health"
- **Don't anthropomorphise**: "Heidi is designed to..." not "Heidi understands..."
- **No em dashes or Oxford commas** -- keep punctuation simple

## Heidi Product Areas (for categorization)

```
Getting Started
├── Account setup
├── First session walkthrough
└── Voice styles (Brief, Goldilocks, Detailed, Super Detailed)

Transcription & Notes
├── Session capture
├── Transcript quality
├── Note generation
└── Ask Heidi

Templates
├── Creating templates
├── Customizing templates
├── Sharing team templates
└── Template troubleshooting

Integrations
├── EHR/PMS connections
├── Best Practice
├── MedicalDirector
└── Other integrations

Teams & Enterprise
├── Team management
├── Shared templates
├── Evidence guidelines
└── Admin controls

Billing & Account
├── Subscription tiers
├── Payment and invoices
└── Account settings
```

## Compliance Check for Articles

Before publishing, verify the article does NOT:
- Disclose LLM/model information
- Include patient-identifying information
- Provide medical advice
- Reference internal technical architecture
- Use "Heidi AI" or "Heidi Health"

## Review Cadence

| Activity | Frequency |
|----------|-----------|
| New article peer review | Before publishing |
| Top-traffic accuracy audit | Quarterly |
| Stale content check (6+ months old) | Monthly |
| Known issue status updates | Weekly |
| Gap analysis (top ticket topics without articles) | Quarterly |

## Knowledge Capture Triggers

After resolving a ticket, suggest capturing the knowledge if:
- Same question has come up before or likely will again
- Research took significant effort
- Answer corrects a common misunderstanding
- Answer involves nuance that's easy to get wrong

Also tag conversations for product feedback per the [Tagging SOP](https://www.notion.so/303ca630286e81f597f4ebb59d4ed7c6) when they contain Comms or Evidence feedback.
