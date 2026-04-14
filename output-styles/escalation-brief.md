---
name: escalation-brief
description: Structured format for internal escalation briefs sent to engineering, product, compliance, or leadership teams.
---

# Escalation Brief Output Style

Use this format when packaging an escalation for any internal team. The goal is to give the receiving team everything they need to act without asking follow-up questions.

## Structure

```
ESCALATION: [One-line summary -- specific, not vague]
Severity: [Critical / High / Medium]
Target: [Support Engineering / Product / Compliance / Integrations / Sales / Finance / Clinical Safety / Leadership]

IMPACT
- Customers affected: [Who and how many -- include plan tier]
- Region: [AU / UK / US / EU / CA / ZA]
- Workflow impact: [What they can't do -- be specific]
- Revenue at risk: [ARR if known, or "N/A"]
- SLA status: [Within SLA / At risk / Breached]

ISSUE DESCRIPTION
[3-5 sentences. What is happening, when it started, what the scope is. No jargon. A product manager should be able to read this.]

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
- Escalation risk: [Will they escalate further? Churn risk?]

WHAT'S NEEDED
- [Specific ask: investigate, fix, decide, approve, unblock]
- Deadline: [Date/time -- or "ASAP" for Critical]

SUPPORTING CONTEXT
- [Intercom conversation link]
- [Linear ticket link if exists]
- [Relevant SOP link]
- [Slack thread link if relevant]
```

## Rules

- Lead with impact, not history
- Be specific: "5 clinicians at Greenfield Medical can't generate notes" not "some users have issues"
- Include the customer's plan tier -- it affects priority
- Always include what's been tried so the receiving team doesn't repeat work
- One escalation per brief. If multiple issues, file multiple briefs.
