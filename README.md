# ⚡ n8n AI Speed-to-Lead Qualification Engine

[![n8n](https://img.shields.io/badge/n8n-Workflow-FF6C37?style=flat-square&logo=n8n)](https://n8n.io)
[![Retell AI](https://img.shields.io/badge/Retell_AI-Voice_Agent-blue?style=flat-square)](https://retellai.com)
[![OpenAI](https://img.shields.io/badge/OpenAI-GPT_4o-412991?style=flat-square&logo=openai)](https://openai.com)
[![Airtable](https://img.shields.io/badge/Airtable-CRM-18BFFF?style=flat-square&logo=airtable)](https://airtable.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](LICENSE)

A production-grade, event-driven lead automation system built for instant lead response, intelligent qualification, and seamless CRM synchronization.

This engine bridges the gap between marketing capture and sales qualification by initiating **AI-powered outbound voice calls** the moment a lead is captured, analyzing the conversation using structured LLM outputs, and updating your CRM automatically.

---

## 🏗 System Architecture

The architecture is fully event-driven, relying on decoupled webhooks and an idempotency ledger rather than polling.

```mermaid
graph LR
    Lead([Lead Form]) -->|Webhook| Inbound[Inbound Capture]
    Inbound -->|Normalize & Resolve| CRM[(Airtable CRM)]
    CRM -->|Trigger| VoiceAgent[Retell AI Voice Agent]
    VoiceAgent -->|Call Events Webhook| Ledger[Event Ledger & Idempotency]
    Ledger -->|Transcript| LLM{OpenAI GPT-4}
    LLM -->|Structured Output| Qualification[Lead Scoring & Intent]
    Qualification --> CRM
    Qualification -->|High Intent| Alerts((Slack / Email Alerts))
```

*For more details, see the [Architecture Documentation](docs/architecture/system-overview.md).*

## ✨ Core Capabilities

### 🛡️ Robust Data Handling
- **Instant Inbound Capture**: Webhook-based lead ingestion for sub-second response times.
- **Input Sanitization**: Strict E.164 phone validation and email normalization.
- **Identity Resolution**: Deterministic matching with Identity Conflict quarantine for edge cases.
- **CRM-First Persistence**: State is saved to Airtable before any external actions are triggered.

### 🤖 AI-Powered Operations
- **Voice Agent Orchestration**: Automated outbound calling via Retell AI.
- **Prompt-Injection Defense**: Strict boundaries applied to user transcripts to prevent LLM hijacking.
- **Structured AI Qualification**: LLMs forced to output strictly typed JSON (BANT framework).
- **Advanced Analysis**: Lead scoring, intent classification, sentiment analysis, and urgency detection.
- **Deterministic Opt-out**: Hardcoded detection for "do not call" requests.

### 🔒 Enterprise Security & Reliability
- **Secure Webhooks**: HMAC signature authentication for all incoming events.
- **Replay Protection**: Timestamps checked against configurable replay windows.
- **Event-Ledger Idempotency**: Guarantees exactly-once processing for webhook events.
- **Production Failure Handling**: Multi-event call lifecycle processing and dead-letter queues.

## 📂 Repository Structure

This repository is structured for production deployment and maintainability:

```text
n8n-ai-speed-to-lead-qualification-engine/
├── workflows/     # Sanitized n8n workflow JSON exports
├── docs/          # Comprehensive system documentation
├── schemas/       # JSON Schemas for AI, Webhooks, and CRM
├── config/        # Business rules and scoring configuration
├── prompts/       # Version-controlled AI prompts
├── fixtures/      # Mock payloads for unit and acceptance testing
├── scripts/       # Utilities for validation and security scanning
├── tests/         # Unit, integration, and security test suites
├── deployment/    # Docker Compose and deployment checklists
└── .github/       # CI/CD pipelines and issue templates
```

## 🚀 Quick Start

1. **Clone the repository:**
   ```bash
   git clone https://github.com/RishvinReddy/n8n-AI-Speed-to-Lead-Qualification-Engine.git
   cd n8n-AI-Speed-to-Lead-Qualification-Engine
   ```

2. **Environment Variables:**
   Copy the example environment file and fill in your API keys:
   ```bash
   cp .env.example .env
   ```
   *(See [Environment Variables Documentation](docs/setup/environment-variables.md) for details).*

3. **Import Workflows:**
   Import the JSON files from `workflows/production/` into your n8n instance.

4. **Detailed Setup Guides:**
   - [Airtable Configuration](docs/setup/airtable-setup.md)
   - [Retell AI Agent Setup](docs/setup/retell-setup.md)
   - [OpenAI Integration](docs/setup/openai-setup.md)

## 📖 Documentation

Comprehensive documentation is available in the [`docs/`](docs/) directory:
- 🏗 **[Architecture](docs/architecture/system-overview.md)**: System overview, event-driven pipelines, and identity resolution.
- 🔐 **[Security](docs/security/security-model.md)**: Threat models, webhook authentication, and PII minimization.
- 🧠 **[AI Engine](docs/ai/qualification-engine.md)**: Prompt engineering, structured outputs, and lead scoring logic.
- 🔄 **[Lifecycle](docs/lifecycle/lead-lifecycle.md)**: Lead, call, and webhook event state machines.
- ⚙️ **[Operations](docs/operations/deployment.md)**: Deployment checklists, monitoring, and failure handling.

## 🧪 Testing and Validation

The project includes a suite of fixtures and validation scripts to ensure system integrity before deployment.
```bash
# Validate JSON schemas and workflows
python scripts/validate_schemas.py
python scripts/validate_workflow.py

# Security checks
python scripts/scan_for_secrets.py
```

## 🤝 Contributing

Contributions are welcome! Please read our [Contributing Guidelines](CONTRIBUTING.md) and [Code of Conduct](CODE_OF_CONDUCT.md) before submitting a pull request. 

Ensure you check out the [Issue Templates](.github/ISSUE_TEMPLATE/) when filing bugs or proposing new features.

## 📄 License

This project is licensed under the [MIT License](LICENSE).
