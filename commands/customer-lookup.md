---
description: Look up a customer in HubSpot by email, name, or company to get account context
argument-hint: "<email, name, or company>"
---

# Customer Lookup

> If you see unfamiliar placeholders or need to check which tools are connected, see [CONNECTORS.md](../CONNECTORS.md).
> Always apply the compliance-check skill. Never include patient-identifying information in output.

Look up a customer in HubSpot to understand who they are, what plan they're on, and whether they're a managed account -- before you respond to their conversation.

## Usage

```
/customer-lookup <email, name, or company name>
```

Examples:
- `/customer-lookup dr.smith@greenfield.com.au`
- `/customer-lookup Greenfield Medical Centre`
- `/customer-lookup Sarah Smith`

## Workflow

### 1. Search HubSpot

Use ~~CRM (HubSpot) to search for the contact or company:
- **Email** (most reliable): search contacts by email
- **Name**: search contacts by name
- **Company**: search companies by name

### 2. Enrich with Company Context

If a contact is found, look up their associated company to get:
- Subscription tier, user count, region
- Account owner / CSM
- Deal status, ARR

### 3. Output

Present the customer context using the format from the **customer-lookup** skill. Flag clearly if this is a managed account.

### 4. Offer Next Steps

- "Want me to look up their Intercom conversation with /conversation-lookup?"
- "Should I draft a response with /draft-response?"
- "Need me to research their issue with /research?"
