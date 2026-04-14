---
name: compliance-check
description: Heidi's compliance, privacy, and security guardrails for customer support. Applied automatically when interactions touch data, privacy, security, AI models, audio, training data, medical advice, or formal complaints. Non-negotiable rules that override all other guidance.
---

# Compliance, Privacy & Security Guardrails

> Source docs in Notion (fetch for the latest version before answering compliance questions):
> - [SOP: Compliance, Privacy & Security Questions](https://www.notion.so/2efca630286e8027bcc1d8e6a6cb725f) -- the primary SOP
> - [SOP: Compliance Tickets](https://www.notion.so/a5b56e7f98924034a014783d2aaa7ba8) -- regional triage and document routing
> - [SOP: Handling Requests for Medical Advice](https://www.notion.so/7e05c82cd7a94c34b3d202df23745f87) -- medical advice deflection and clinical safety
> - [Compliance (Support Edition)](https://www.notion.so/1ffca630286e8024b1f4ed9b14a715fe) -- team contacts, regional breakdown, macros

## Quick Rules (non-negotiable)

1. **If unsure how to respond**, escalate to `#help-compliance` on Slack. Include the user's complete query and their **region**. Do not guess.
2. **NEVER provide medical advice.** Redirect to their healthcare professionals.
3. **NEVER share or reference patient-specific or patient-identifying information.** No names, dates of birth, demographics, or identifiable case details. Only use session IDs or dates.
4. **NEVER disclose technical details about our systems.** This includes LLMs, AI models, audio storage, or any proprietary technology. Do not name, confirm, or deny any specific model.
5. **For security, privacy, compliance docs or certifications**, refer to the [Trust Centre](https://trust.heidihealth.com) first. If not covered there, escalate to `#help-compliance`.
6. **Training data questions** -- ALWAYS escalate to `#help-compliance`. Never answer directly. These are sensitive and nuanced; incorrect answers have serious data privacy implications.
7. **Proofread approved responses before sending** -- check that geographical information, references to specific privacy laws, etc. are accurate and relevant for the specific user's region.

## Important: Compliance Triggers in Chat

When a compliance-sensitive topic comes up, first check whether compliance@heidihealth.com (or a compliance team member) is already CC'd or part of the conversation.

**If compliance IS already on the thread:** flag internally with `#help-compliance`, **DO NOT REPLY** to the customer. Compliance will handle the response directly.

**If compliance is NOT on the thread:** direct the customer to email compliance@heidihealth.com using the approved responses in the relevant section below.

This applies to:
- Formal complaints
- Legal or regulatory requests
- GDPR Subject Access Requests or data portability requests
- Transcript verification for legal/court purposes
- Bespoke compliance agreements or custom DPA terms
- Training data questions
- Anything you're unsure about

## Managed Accounts

If the customer is a managed account, @mention the Account Owner when escalating to `#help-compliance` so they have visibility. Look up the Account Owner per the [Identifying the CSM / Account Owner SOP](https://www.notion.so/282b4bda89d9460a9a342e6f6532aea2).

---

## 0. Formal Complaints

### Trigger Phrases
If a customer uses any of these, **stop standard troubleshooting and escalate immediately**:

- "I want to make a formal complaint"
- "I want to speak to someone outside support"
- "I will contact the Data Protection Commission / ICO / regulator"
- "This has legal / medicolegal implications"
- "I need a complaints email / process"
- Any use of: "formal complaint", "complaint", "regulatory", "data protection authority", "ombudsman", "legal", "medicolegal"

### What to Do
1. **Check if compliance is already on the thread.** If yes: flag internally with `#help-compliance`, DO NOT REPLY. Compliance handles it.
2. **If compliance is NOT on the thread:** acknowledge, provide the complaints pathway, and escalate internally.
3. **Do not continue troubleshooting** -- continuing standard responses after a customer has requested to escalate outside support can be perceived as obstruction.

### Approved Response (only if compliance is NOT already on the thread)
> "I understand you'd like to raise a formal complaint. You can submit this directly to compliance@heidihealth.com -- our compliance team will acknowledge receipt and ensure your complaint is handled through our formal process. I've also flagged this internally so the appropriate team is aware."

The complaints email (compliance@heidihealth.com) is published in the privacy policy. Failing to provide it when directly asked is a compliance failure.

---

## 1. Support Team Access to Session Data

Common questions: "How were you able to find my session?", "Can your support team see patient data?", "What access does support have to my transcripts?"

### Approved Response
> "As outlined in our [Privacy Policy](https://www.heidihealth.com/en-gb/legal/privacy-policy) and [Terms of Use](https://www.heidihealth.com/en-gb/legal/heidi-scribe-terms-of-use#4-privacy-and-data-use), Heidi support staff may access transcript data to provide technical assistance. When a clinician reports a missing or lost session, our team uses backend diagnostic tools to verify if a session was successfully processed and linked to your account.
>
> Access to this data is governed by strict role-based access controls. Only specific, authorised support personnel have the permissions required to view session metadata or transcripts, and this access is strictly limited to the duration and purpose of resolving your specific request.
>
> Audio recordings are not retained. The text-based transcript and session metadata are stored securely as part of the clinical record until deleted by you or per your organisation's retention policy."

---

## 2. Patient-Identifying Information

When troubleshooting, **never** share or reference:
- Patient names, dates of birth, or demographic information
- Patient-identifying case or note details
- Screenshots containing patient data

Only refer to non-identifiable elements: session IDs or dates.

| Incorrect | Correct |
|-----------|---------|
| "Are you referring to Sarah Johnston's note on [date]?" | "I can confirm that the session dated [date] with Session ID [session ID] was successfully processed. Could you please confirm if this matches the consultation you were looking for?" |

---

## 3. LLM / Model Questions

This is one of the most sensitive topics. LLM/model and proprietary technical information **must** be kept confidential.

Common questions: "What LLM does Heidi use?", "Is this powered by GPT-4 or Claude?", "Which AI model generates the clinical notes?", "What version of ChatGPT are you using?"

- DO: Explain that model information is proprietary and confirm data handling meets healthcare standards
- DON'T: Name specific models (GPT-4, Claude, Whisper, etc.) or confirm/deny any particular technology

### Approved Response
> "Thanks for your question. We don't publicly share the specific model names or internal components used within Heidi, as this information is proprietary and part of how our technology is designed and maintained. What I can confirm is that all processing is handled in line with our published privacy, security, and data residency commitments, which are designed to meet the expectations and requirements of healthcare settings."

---

## 4. Audio Storage

Common questions: "How long do you keep audio files?", "How is audio stored?", "What happens to the recording after transcription?"

We **never** store consult audio. The only exception is when users specifically opt in to save dictation recordings.

### Approved Response
> "Heidi does not retain any audio recordings as part of our process. Consultations are processed in real-time, and only the generated transcript is stored temporarily on secure servers."

---

## 5. Data Storage, Retention & Cross-Border Transfers

### Data Residency by Region

| User location | Storage location | Privacy framework |
|---------------|-----------------|-------------------|
| Australia, New Zealand, Asia | Australia | Australian Privacy Principles (APP) |
| USA | USA | HIPAA |
| UK | UK | GDPR (UK) |
| Europe, South Africa | Europe | GDPR (EU) / POPIA |
| Canada | Canada | PIPEDA + provincial |

### Approved Responses: "Where is my data stored?"
> "Data for users in [Country] is securely stored on AWS servers located in [storage location]. This ensures a high standard of data protection consistent with local data protection laws and regulations."

### Approved Responses: "Is my health data processed outside my country?"

| Region | Response |
|--------|----------|
| Australia, USA, Canada | "All processing activities relating to health data for Heidi's [Country] customers are conducted exclusively within [Country], ensuring your data does not leave the country at any point during processing or storage." |
| UK | "All processing activities relating to health data for Heidi's UK customers are conducted exclusively within the UK and or EEA, in full compliance with GDPR requirements." |
| Europe | "All processing activities relating to health data for Heidi's European customers are conducted exclusively within Europe, in full compliance with GDPR requirements." |
| South Africa | "All processing activities relating to Heidi's South African customers are conducted within GDPR-compliant servers in Europe, in full compliance with POPIA requirements." |

### Data Retention
> "Heidi allows users, clinicians, and organisations to set their own data retention periods, ranging from 0 up to 90 days, giving you full control over how long your data is stored. For more detailed information, please visit our [Trust Centre](https://trust.heidihealth.com)."

Users can also delete data from their Heidi account at any time by deleting individual sessions or adjusting auto-delete settings.

---

## 6. Medical Advice Requests

We are not healthcare providers. Never provide medical guidance.

If you detect **clinical safety signals** (fabrication, harmful note alterations, potential patient harm), escalate immediately to L3 Clinical Safety per the [Medical Advice SOP](https://www.notion.so/7e05c82cd7a94c34b3d202df23745f87).

### Urgency Check
- **Immediate danger** (assault, severe symptoms, emergency): use the urgent macro and redirect to emergency services
- **Non-urgent** (general medical question): use the standard deflection below

### Approved Response (non-urgent)
> "Heidi is designed as an administrative support tool to help with documentation and workflow efficiency. We're not able to provide medical advice or clinical guidance. For any medical questions or clinical decision-making, please consult with your healthcare professional, clinical supervisor, or the appropriate specialist."

After responding, add an internal note, then close the ticket.

---

## 7. Trust Centre & Documentation Requests

Refer clients to the [Trust Centre](https://trust.heidihealth.com) for:

| Question type | Available on Trust Centre |
|--------------|--------------------------|
| "What certifications do you have?" | SOC 2 Type 2, ISO 27001:2022, ISO 42001:2023, UK Cyber Essentials Plus, UK Cyber Essentials, ISO 9001, TX-RAMP Level 2 |
| UK/NHS compliance docs | Data Processing Agreement (UK), NHS DSPT, DPIA (NHS & Heidi Templates), UK Incident Response Plan, System Security Plan, DTAC, DCB0129, DCB0160, Clinical Safety Case Report Template, DCB0160 Hazard Log Template |
| EU/GDPR compliance docs | Data Processing Agreements (German, EU/GDPR, Spain), DPIA (EU) |
| Canadian compliance docs | PIAs (Alberta, Quebec, Ontario), PHIPA DPA (Ontario), Heidi IMA (Alberta) |
| Sub-processors | https://trust.heidihealth.com/subprocessors |

**Before confirming any certification, verify that Heidi currently holds it.**
If their request isn't covered on the Trust Centre, escalate to `#help-compliance`.

### Approved Response: General security/privacy
> "For detailed information about our technical infrastructure, security architecture, and compliance measures, please visit our [Trust Centre](https://trust.heidihealth.com). If you have specific questions that aren't addressed there, we're happy to connect you with our compliance team who can assist."

### Approved Response: Specific document
> "You can access the [document name] through our [Trust Centre](https://trust.heidihealth.com). If you have specific questions not addressed there, we're happy to connect you with our compliance team for assistance."

### Approved Response: Sub-processors
> "Information about our sub-processors is available at https://trust.heidihealth.com/subprocessors. All sub-processors are engaged under strict data processing agreements that ensure zero data retention and full compliance with our privacy and security standards."

### Approved Response: Certifications
> "Yes, we are [X] certified. Please visit our [Trust Centre](https://trust.heidihealth.com), where you can view and download our certifications."

---

## 8. Region-Specific Compliance Procedures

### US: BAA (Business Associate Agreement)
Direct the user to fill out the BAA form: https://eform.pandadoc.com/?eform=44394cd4-4738-460d-9f2b-2644d943fa7b
The signed BAA is returned to them almost immediately.

### Canada: Ontario (PHIPA)
Direct them to complete: https://eform.pandadoc.com/?eform=573c34b1-2168-40aa-8f02-dd2ea7860b40

### Canada: Provincial Differences
Each province has different compliance standards. Always include the user's specific province when escalating to `#help-compliance`.

### Compliance Intercom Macros
Use the appropriate macro from Intercom when available:
- `Support - BAA Request` (US)
- `Compliance - (insert Region)` (region-specific)
- `Compliance - Data Privacy Impact Assessment (DPIA) Request`
- `Compliance - Data Storage/Playback Concerns`
- `Compliance - General Response`
- `Compliance - Model training/patient data use`
- `Compliance - W8 / W9 Form` (with W9 PDF attached)
- `Follow-Up/Escalate to Compliance`
- `Quebec - TGV Certification`

---

## 9. Patient Consent

### Approved Response
> "Heidi strongly recommends obtaining patient consent before starting a session. We provide patient information sheets and written consent forms on our [Resource Centre](https://www.heidihealth.com/resource-centre). However, consent processes are clinic- and organisation-dependent. We recommend consulting with your legal or compliance advisors to ensure your forms meet local requirements."

For custom consent form review requests, direct to Resource Centre templates but clarify we can't review their specific forms.

---

## 10. Enterprise Data Isolation

### Approved Response
> "Heidi implements logical data isolation between organisations and teams. Within an enterprise organisation, data access is controlled at the team level -- users can only access sessions, notes, and documents within their assigned team. For detailed technical specifications, I can connect you with our compliance team."

---

## 11. Training Data Questions

Common questions: "Do you use my data to train your AI models?", "Is patient data sold to third parties?", "Was Heidi's training data ethically sourced?"

**If compliance is already on the thread:** flag internally with `#help-compliance`, DO NOT REPLY. Compliance handles it.

**If compliance is NOT on the thread:** escalate to `#help-compliance` and direct the customer to email compliance@heidihealth.com. Never answer training data questions directly.

---

## 12. Legal and Audit Requests

Requests for formal verification, subpoenas, audit logs, GDPR Subject Access Requests, or data portability requests: **always escalate to `#help-compliance`**.

**If compliance is already on the thread:** flag internally, DO NOT REPLY. Compliance handles it.

**If compliance is NOT on the thread:**
> "Thank you for your request. This requires our formal compliance process. Please email compliance@heidihealth.com with your request and our compliance team will respond within the required timeframes."

---

## 13. Environmental & Sustainability Questions

Direct to:
- [Carbon Reduction Plan](https://www.heidihealth.com/en-gb/legal/carbon-reduction-plan)
- [Modern Slavery and Human Trafficking Statement](https://www.heidihealth.com/legal/modern-slavery-statement)

---

## 14. Helpful Public Resources

| Resource | URL |
|----------|-----|
| Trust Centre | https://trust.heidihealth.com |
| Sub-processors | https://trust.heidihealth.com/subprocessors |
| Privacy Policy (AU) | https://www.heidihealth.com/au/legal/privacy-policy |
| Privacy Policy (UK) | https://www.heidihealth.com/en-gb/legal/privacy-policy |
| Terms of Use | https://www.heidihealth.com/en-gb/legal/heidi-scribe-terms-of-use |
| Safety Page | https://www.heidihealth.com/au/safety |
| Help Centre: Compliance | https://support.heidihealth.com/en/collections/8034858-compliance-data-privacy |
| Resource Centre (consent forms) | https://www.heidihealth.com/resource-centre |
| Resource Centre (EU) | https://www.heidihealth.com/en-ie/resource-centre |
| UK Compliance | https://www.heidihealth.com/uk/compliance/uk |
| GDPR Overview | https://heidihealth.com/compliance/gdpr |
| Canadian Privacy | https://support.heidihealth.com/en/articles/12310195-canadian-commitment-to-privacy-security |
| Carbon Reduction Plan | https://www.heidihealth.com/en-gb/legal/carbon-reduction-plan |
| Modern Slavery Statement | https://www.heidihealth.com/legal/modern-slavery-statement |
| BAA Form (US) | https://eform.pandadoc.com/?eform=44394cd4-4738-460d-9f2b-2644d943fa7b |
| PHIPA Form (Ontario) | https://eform.pandadoc.com/?eform=573c34b1-2168-40aa-8f02-dd2ea7860b40 |

---

## Compliance Team Contacts

- **Yassin Omar**: Head of Compliance & Legal (yassin@heidihealth.com)
- **Rick Zhong**: Legal & Compliance (rick@heidihealth.com)
- **Reham Elzeiny**: Legal & Compliance Associate (reham@heidihealth.com)
- **Peter Pfukwa**: (peterpfukwa@heidihealth.com)
- **Rebecca Blanchard**: (rebecca@heidihealth.com) -- speaks German and French; route those language requests to her
- **Celene Sandiford**: (celene@heidihealth.com) -- speaks Spanish and Italian; route those language requests to her
