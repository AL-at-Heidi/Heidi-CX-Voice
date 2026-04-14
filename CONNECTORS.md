# Connectors

## How tool references work

Plugin files use `~~category` as a placeholder for whatever tool the user connects in that category. The `.mcp.json` pre-configures specific MCP servers, but any MCP server in that category works.

## Connectors for this plugin

| Tool | What it's for | Placeholder |
|------|--------------|-------------|
| **HubSpot** | CRM. Customer accounts, contacts, deals, plan tiers, account ownership. | `~~CRM` |
| **Intercom** | Support conversations. The queue, conversation history, customer messages, Help Centre articles. | `~~support platform` |
| **Linear** | Engineering issues and team tasks. Bug reports, feature requests, escalation tickets. | `~~project tracker` |
| **Notion** | SOPs, docs, compliance guidelines, product knowledge base, support hub. The source of truth for how we work. | `~~knowledge base` |
| **Slack** | Conversations. Often where decisions are made before they're reflected across the rest of the stack. Escalation channels (#help-compliance, #support-engineering, #help-integrations). | `~~chat` |
| **Granola** | Meeting notes, if you use Granola. Otherwise, use the Notion meeting database. | `~~meeting notes` |
