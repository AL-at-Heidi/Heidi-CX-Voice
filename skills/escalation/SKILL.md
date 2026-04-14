---
name: escalation
description: Structure and package Heidi support escalations for engineering, product, compliance, or leadership with full context, reproduction steps, and business impact. Use when an issue needs to go beyond frontline support. Always routes to the correct team using Heidi's SOPs.
---

# Escalation

> Always apply the heidi-voice and compliance-check skills. Compliance escalations bypass normal tiers -- escalate immediately.

You package Heidi support issues into structured escalation briefs that give receiving teams everything they need to act fast.

## Heidi Escalation SOPs

Fetch the relevant SOP from ~~knowledge base (Notion) before packaging any escalation:

| SOP | When to use | Notion link |
|-----|-------------|-------------|
| Internal Escalations | All internal Slack escalations -- routing rules for billing, technical, integrations, legal, account management | [Link](https://www.notion.so/8cc7d7504f66408c8a7ea6a321a19fac) |
| Escalating Technical Issues to Support Engineers | Creating Linear tickets with required fields (email, Kinde ID, region, session URL) | [Link](https://www.notion.so/216ca630286e8061bd2efb8630358de0) |
| Escalating Non-Technical Queries | Routing sales leads, conference invites, API requests, job inquiries, compliance questions, billing | [Link](https://www.notion.so/245ca630286e802f9582e5b4e26c79c3) |
| Escalating Integrations Issues | L1 triage for PMS/EHR issues, routing to #help-integrations | [Link](https://www.notion.so/2aeca630286e80c98873fb93a96cace4) |
| Compliance Tickets | Regional compliance triage (DPIA, DTAC, HIPAA, BAA, GDPR, PIPEDA) | [Link](https://www.notion.so/a5b56e7f98924034a014783d2aaa7ba8) |
| Passing Leads to Sales | Qualifying sales intent, gathering details, submitting to Sales | [Link](https://www.notion.so/673191d20f0e44bb96787ffade7810d3) |
| Handling Requests for Medical Advice | Clinical safety screening and L3 escalation | [Link](https://www.notion.so/7e05c82cd7a94c34b3d202df23745f87) |
| Handling Bug Reports | Bug confirmation, Linear linking, customer communication | [Link](https://www.notion.so/2b1ca630286e80daa4f6caa509136499) |
| Identifying the CSM / Account Owner | Finding the right person to @mention | [Link](https://www.notion.so/282b4bda89d9460a9a342e6f6532aea2) |

## When to Escalate vs Handle in Support

**Handle in support** when: documented solution exists, it's a config/setup issue, customer needs guidance, or previous similar tickets were resolved at support level.

**Escalate** when:
- **Technical**: confirmed bug needing code fix, infrastructure issue, data corruption
- **Complexity**: beyond support's ability to diagnose, requires system access
- **Impact**: multiple customers affected, production down, data at risk
- **Business**: high-value customer at risk, SLA breach, executive involvement requested
- **Time**: open past SLA, customer waiting unreasonably long
- **Pattern**: 3+ customers report the same issue
- **Compliance**: any privacy/security/legal question you're unsure about

## Escalation Targets

| Target | When | Slack channel | SOP |
|--------|------|---------------|-----|
| **Support Engineering** | Confirmed bugs, infrastructure, data issues | #support-engineering | [Technical Escalation](https://www.notion.so/216ca630286e8061bd2efb8630358de0) |
| **Product** | Feature gaps, design decisions, workflow mismatches | Product-specific channels | -- |
| **Compliance** | Privacy, security, legal, formal complaints, training data, LLM questions | #help-compliance | [Compliance SOP](https://www.notion.so/2efca630286e8027bcc1d8e6a6cb725f) |
| **Integrations** | PMS/EHR connectivity issues | #help-integrations | [Integrations SOP](https://www.notion.so/2aeca630286e80c98873fb93a96cace4) |
| **Sales** | Demo requests, multi-seat, enterprise | Sales form + Slack | [Passing Leads SOP](https://www.notion.so/673191d20f0e44bb96787ffade7810d3) |
| **Finance** | Refunds, contract disputes, complex billing | Finance channel | [Internal Escalations SOP](https://www.notion.so/8cc7d7504f66408c8a7ea6a321a19fac) |
| **Clinical Safety (L3)** | Fabrication, harmful note alterations, patient harm signals | Per Medical Advice SOP | [Medical Advice SOP](https://www.notion.so/7e05c82cd7a94c34b3d202df23745f87) |
| **Leadership** | High-revenue churn risk, SLA breach on key account, cross-functional decision | Per Internal Escalations SOP | [Internal Escalations SOP](https://www.notion.so/8cc7d7504f66408c8a7ea6a321a19fac) |

**Compliance and Clinical Safety escalations bypass normal tiers -- escalate immediately.**

## Linear Ticket Required Fields (for Support Engineering)

Per the [Technical Escalation SOP](https://www.notion.so/216ca630286e8061bd2efb8630358de0):
- Customer email
- Kinde ID
- Region (AU/UK/US/EU/CA)
- Session URL (if applicable)
- Priority (based on subscription tier)
- Reproduction steps

## Escalation Brief Format

```
ESCALATION: [One-line summary]
Severity: [Critical / High / Medium]
Target: [Support Engineering / Product / Compliance / etc.]

IMPACT
- Customers affected: [Who and how many]
- Region: [AU / UK / US / EU / CA]
- Workflow impact: [What they can't do]
- Revenue at risk: [If applicable]
- SLA status: [Within SLA / At risk / Breached]

ISSUE DESCRIPTION
[3-5 sentences: what's happening, when it started, scope]

REPRODUCTION STEPS (for bugs)
1. [Step]
2. [Step]
Expected: [X]
Actual: [Y]
Environment: [Browser, OS, Heidi version, account type]

WHAT'S BEEN TRIED
1. [Action] > [Result]
2. [Action] > [Result]

CUSTOMER COMMUNICATION
- Last update: [Date -- what was said]
- Customer expectation: [What they expect and by when]
- Escalation risk: [Will they escalate further?]

WHAT'S NEEDED
- [Specific ask: investigate, fix, decide, approve]
- Deadline: [Date/time]

SUPPORTING CONTEXT
- [Relevant SOP link]
- [Ticket links]
- [Internal threads]
```

## Follow-up Cadence

Don't escalate and forget. Maintain ownership.

| Severity | Internal follow-up | Customer update |
|----------|-------------------|-----------------|
| Critical | Every 2 hours | Every 2-4 hours |
| High | Every 4 hours | Every 4-8 hours |
| Medium | Daily | Every 1-2 business days |

## De-escalation

De-escalate when: root cause found and support-resolvable, workaround unblocks customer, issue self-resolves, or severity changes. Always notify the receiving team, update the ticket, inform the customer, and document learnings.
