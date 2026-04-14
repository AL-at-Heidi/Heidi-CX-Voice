---
name: customer-lookup
description: Look up a customer in HubSpot to get account context before handling a conversation. Use when you need to understand who the customer is, what plan they're on, whether they're a managed account, their deal status, or any other CRM context that affects how they should be supported.
---

# Customer Lookup

> Always apply the compliance-check skill. Never include patient-identifying information in outputs.

You look up customers in HubSpot to give support agents the context they need before responding to a conversation.

## When to Use

- Before responding to any conversation where you don't know the customer's context
- When the conversation-lookup or draft-response skills need account context
- When you need to identify if a customer is managed (has a CSM/Account Owner)
- When routing an escalation and need to know plan tier or revenue at risk
- When a billing question comes in and you need account details

## What to Look Up

### 1. Contact Lookup

Search ~~CRM (HubSpot) for the contact by email address (preferred) or name.

Key fields to extract:
- **Name and email**
- **Associated company** (practice/clinic name)
- **Lifecycle stage** (lead, customer, etc.)
- **Owner** (CSM or Account Owner -- important for managed accounts)
- **Any custom attributes** relevant to support (region, plan, etc.)

### 2. Company Lookup

If a contact is found, look up their associated company.

Key fields to extract:
- **Company name**
- **Subscription tier** (Free, Pro, Practice, Enterprise)
- **Number of users / seats**
- **Industry / specialty** (if set)
- **Region** (important for data residency and compliance)
- **Deal status** (active, churning, expanding?)
- **Account owner** (the CSM -- critical for managed account escalations)
- **ARR / monthly spend** (relevant for escalation severity)

### 3. Deal Context (if relevant)

If the customer has active deals, note:
- Deal stage (are they mid-sales cycle?)
- Deal value (relevant for escalation priority)
- Close date (time pressure?)

## Output Format

```
### Customer Context

**Contact:** [Name] ([email])
**Company:** [Company name]
**Plan:** [Free / Pro / Practice / Enterprise]
**Region:** [AU / UK / US / EU / CA]
**Account Owner:** [Name] (or "No assigned owner -- not a managed account")
**Users:** [Number of seats/users]
**Status:** [Active customer / Lead / Churning / etc.]

**Notes:**
- [Any relevant context: active deals, recent escalations, VIP, etc.]
- [Managed account flag if applicable]
```

## How This Connects to Other Skills

- **conversation-lookup**: customer-lookup provides the account context that conversation-lookup can't get from Intercom alone
- **draft-response**: knowing the plan tier and relationship stage changes the tone and urgency
- **escalation**: managed accounts need the Account Owner @mentioned; ARR affects severity assessment
- **compliance-check**: region determines data residency responses and which compliance docs to provide

## Managed Account Check

Per the [Identifying the CSM / Account Owner SOP](https://www.notion.so/282b4bda89d9460a9a342e6f6532aea2):

If the company has an assigned Account Owner in HubSpot, this is a **managed account**. Flag this clearly in the output -- it affects:
- Escalation routing (@mention the Account Owner)
- Response priority
- Who needs visibility on compliance escalations

If HubSpot doesn't show an owner, also check the [Notion Support Memo](https://www.notion.so/282b4bda89d9460a9a342e6f6532aea2) or ask in Slack.
