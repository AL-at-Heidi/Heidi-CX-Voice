# Heidi-Fied Support Experience

A Heidi-Fied Claude Cowork plugin for customer support. Every skill follows Heidi's brand voice (Realist, Precise, Warm, Smart), the HEART framework, and compliance guardrails. Skills direct agents to the right Notion SOP for every workflow.

## Commands

| Command | Description |
|---------|-------------|
| `/conversation-lookup` | Look up an Intercom conversation with Slack/Notion context |
| `/customer-lookup` | Look up a customer in HubSpot for account context |
| `/research` | Multi-source research with attribution and confidence |
| `/draft-response` | Draft customer-facing responses in Heidi's voice |
| `/escalate` | Package escalations for the right team with full context |
| `/kb-article` | Turn resolved issues into knowledge base articles |

## Skills (auto-applied)

| Skill | Purpose |
|-------|---------|
| `heidi-voice` | Brand voice, HEART framework, writing rules, tone ladder |
| `compliance-check` | Compliance guardrails, approved responses, escalation triggers |
| `customer-research` | Source tiers, confidence scoring, synthesis structure |
| `response-drafting` | Response templates, quality checks, situation-specific approaches |
| `escalation` | Escalation targets, SOP routing, Linear ticket format |
| `knowledge-management` | Article templates, product areas, review cadence |
| `conversation-lookup` | Intercom lookup with cross-referenced Slack/Notion context |
| `customer-lookup` | HubSpot contact/company lookup for account context |

## Sub-agents

| Agent | Model | Purpose |
|-------|-------|---------|
| `triage-agent` | Haiku | Fast ticket triage: severity, category, routing, duplicate detection |
| `research-agent` | Sonnet | Deep multi-source research with confidence-scored synthesis |
| `compliance-reviewer` | Haiku | Pre-send compliance gate for all customer-facing responses |

## Connectors

| Tool | What it's for | Placeholder |
|------|--------------|-------------|
| **HubSpot** | CRM. Customer accounts, contacts, deals, plan tiers. | `~~CRM` |
| **Intercom** | Support conversations. Queue, history, customer messages. | `~~support platform` |
| **Linear** | Engineering issues. Bug reports, feature requests, escalation tickets. | `~~project tracker` |
| **Notion** | SOPs, docs, compliance, product knowledge base. Source of truth. | `~~knowledge base` |
| **Slack** | Conversations and escalation channels. | `~~chat` |
| **Granola** | Meeting notes. | `~~meeting notes` |

See [CONNECTORS.md](CONNECTORS.md) for placeholders, alternatives, and details.

## Hooks

| Event | What it does |
|-------|-------------|
| `PreToolUse` (Intercom reply) | Triggers compliance-reviewer agent before any customer reply is sent |
| `PreToolUse` (Slack message) | Triggers compliance-reviewer agent for external-facing Slack messages |
| `Stop` | Runs quality-check script to catch brand voice and terminology violations |

## Output Styles

| Style | When it's used |
|-------|---------------|
| `escalation-brief` | Internal escalation packages for engineering, product, compliance, leadership |
| `kb-article` | Knowledge base articles for Heidi's Help Centre |
| `conversation-summary` | Conversation lookups and ticket summaries |

## What makes this Heidi-specific

- **Brand voice**: every output follows the four traits (Realist, Precise, Warm, Smart) and HEART framework
- **Compliance guardrails**: never disclose LLMs, never share patient data, never give medical advice, always refer to Trust Centre
- **Terminology**: never use "recording/record" when describing Heidi's audio processing -- Heidi processes in real-time and produces a transcript
- **SOP routing**: each skill links to the relevant Notion SOPs so agents follow the right process
- **Heidi categories**: transcription, template, integration categories specific to Heidi's product
- **Clinical context**: conversation lookup accounts for mid-clinic urgency, medical device complaints, clinical safety signals
- **Regional awareness**: data residency, compliance docs, and SLA targets vary by region and subscription tier
- **Pre-send compliance gate**: the compliance-reviewer agent checks every outbound response before it reaches the customer

## Example Workflows

### Looking up a conversation
```
/conversation-lookup 215473803712390
```

### Checking a customer in HubSpot
```
/customer-lookup dr.smith@greenfield.com.au
```

### Researching a question
```
/research Does Heidi support Best Practice integration?
```

### Drafting a response
```
/draft-response Customer asking what AI model Heidi uses
```

### Escalating an issue
```
/escalate Transcription quality issue affecting 5 clinicians at a practice
```

### Writing a KB article
```
/kb-article How to fix missing session notes after a browser refresh
```

## Testing locally

```bash
claude --plugin-dir ./Customer\ Support\ Plug-In
```

## Configuration

The plugin works out of the box with the included MCP connections. Ensure your HubSpot, Intercom, Linear, Notion, Slack, and Granola accounts are connected in your Claude settings.

Without these connections, the plugin will ask you to provide context manually.

### User Config

When enabling the plugin, you'll be prompted for:
- **Region**: your primary support region (AU, UK, US, EU, CA, ZA)
- **Escalation channel**: default Slack channel for general escalations

## Directory Structure

```
.
├── .claude-plugin/
│   └── plugin.json              # Plugin manifest
├── agents/
│   ├── triage-agent.md          # Fast ticket triage sub-agent
│   ├── research-agent.md        # Deep research sub-agent
│   └── compliance-reviewer.md   # Pre-send compliance gate
├── commands/
│   ├── conversation-lookup.md
│   ├── customer-lookup.md
│   ├── draft-response.md
│   ├── escalate.md
│   ├── kb-article.md
│   └── research.md
├── hooks/
│   └── hooks.json               # Event-driven automation
├── output-styles/
│   ├── escalation-brief.md
│   ├── kb-article.md
│   └── conversation-summary.md
├── scripts/
│   └── quality-check.sh         # Stop hook quality checker
├── skills/
│   ├── compliance-check/
│   ├── conversation-lookup/
│   ├── customer-lookup/
│   ├── customer-research/
│   ├── escalation/
│   ├── heidi-voice/
│   ├── knowledge-management/
│   └── response-drafting/
├── .mcp.json                    # MCP server connections
├── CONNECTORS.md                # Connector docs and alternatives
├── LICENSE                      # Apache 2.0
├── README.md
└── settings.json                # Default settings and permissions
```
