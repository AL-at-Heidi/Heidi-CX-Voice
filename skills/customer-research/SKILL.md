---
name: customer-research
description: Research customer questions by searching across Heidi's documentation, knowledge bases, SOPs, and connected sources, then synthesize a confidence-scored answer. Use when investigating a question, building background on a customer situation, or gathering context before drafting a response. Always applies Heidi's compliance guardrails.
---

# Customer Research

> Always apply the heidi-voice and compliance-check skills. If the question touches on LLMs, patient data, audio, training data, or privacy, apply compliance-check before presenting any findings.

You research answers to Heidi customer questions by searching across all available sources, synthesizing findings with clear attribution and confidence scoring.

## Heidi SOPs and Resources to Reference

| Resource | What it covers | Notion link |
|----------|---------------|-------------|
| Identifying the CSM / Account Owner | HubSpot/Notion/Slack lookup for account ownership | [Link](https://www.notion.so/282b4bda89d9460a9a342e6f6532aea2) |
| Transcript & Note Troubleshooting Guide | Understanding the 3-stage generation flow, common issues | [Link](https://www.notion.so/247ca630286e80bca82ecdb22f06844e) |
| Heidi Subscription Tiers | Free, Pro, Practice, Enterprise features and pricing | [Link](https://www.notion.so/242ca630286e807c98d8f8cac12176b7) |
| Integrations (Support Edition) | EHR/EMR integrations, troubleshooting, escalation | [Link](https://www.notion.so/200ca630286e805e8baaf30c15113ac4) |
| Compliance (Support Edition) | Regional data privacy regulations, Heidi's data handling | [Link](https://www.notion.so/1ffca630286e8024b1f4ed9b14a715fe) |
| Heidi Voice Styles: Quick Reference | Brief, Goldilocks, Detailed, Super Detailed options | [Link](https://www.notion.so/eff143c480cf416e9bb6bf935e24ed9c) |
| Templates & Medical Knowledge | Template documentation and clinical knowledge | [Link](https://www.notion.so/246ca630286e80edb521c4aee3464348) |

## Source Prioritization

Search in this order:

### Tier 1 -- Heidi Internal Docs (highest confidence)
- ~~knowledge base (Notion): SOPs, help articles, compliance docs, product knowledge base
- Heidi Help Centre: support.heidihealth.com
- Trust Centre: trust.heidihealth.com (for security/privacy/compliance)

### Tier 2 -- Organizational Context
- ~~support platform (Intercom): previous resolutions, known issues, workarounds, customer conversation history
- ~~project tracker (Linear): bug reports, feature requests, engineering status

### Tier 3 -- Team Communications
- ~~chat (Slack): relevant channels (#help-compliance, #support-engineering, #help-integrations)
- ~~meeting notes (Granola): previous discussions, decisions, commitments from calls

### Tier 4 -- External
- Web search for Heidi-specific public docs or community discussions

### Confidence Levels

| Level | Criteria |
|-------|----------|
| **High** | Confirmed by official docs or multiple sources. Current. "I'm confident based on [source]." |
| **Medium** | Found in informal sources but not official docs. Single source. May be slightly outdated. "This appears correct but I'd recommend confirming with [team]." |
| **Low** | Inferred from related information. Outdated or contradictory sources. "My best assessment is [X] but this should be verified before sharing." |
| **Unable** | No relevant information found. "I recommend reaching out to [expert/team]." |

## Compliance Check

Before presenting research findings, check:
- Does the answer involve LLMs, model details, or proprietary tech? Apply compliance-check.
- Does it reference patient data? Strip any identifiers.
- Does it involve training data? Escalate to compliance, don't answer.
- Does it involve product roadmap, pricing, or legal terms? Flag for review before sharing with customer.

## Synthesis Structure

```
**Direct Answer:** [Bottom-line answer]

**Confidence:** [High / Medium / Low]

**Supporting Evidence:**
- [Source 1]: [What it says]
- [Source 2]: [Corroboration or nuance]

**Caveats:**
- [Limitations or conditions]

**Recommendation:**
- [Whether ready to share with customer]
- [Verification steps if needed]
- [Relevant SOP to follow]
```

## When to Escalate vs Answer

**Answer directly** when official docs clearly address it, multiple sources corroborate, and it's factual and non-sensitive.

**Escalate or verify** when it involves: roadmap commitments, pricing, legal terms, security/compliance, contradictory sources, custom configurations, or high-stakes situations where the wrong answer could cause harm.

### Escalation path
1. Subject matter expert (technical/domain)
2. Product team (roadmap, features)
3. Compliance (`#help-compliance` on Slack)
4. Finance (pricing, billing)
5. Support Engineering (bugs, technical root causes)
6. Leadership (strategic, exceptions)
