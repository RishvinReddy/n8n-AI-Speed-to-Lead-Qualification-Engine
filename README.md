# n8n AI Speed-to-Lead & Qualification Engine
A production-oriented, event-driven lead automation system built with n8n, Retell AI, Airtable, and structured LLM analysis.

The engine captures inbound leads, validates and normalizes contact data, resolves customer identity, persists CRM state before external actions, initiates AI-powered outbound calls, authenticates webhook events, prevents duplicate processing through an event ledger, analyzes call transcripts, detects explicit opt-outs, scores lead quality, classifies intent and urgency, updates lead lifecycle state, and triggers high-intent notifications.

## Core Capabilities
- Instant inbound lead capture
- Input sanitization and normalization
- E.164 phone validation
- Email normalization
- Identity resolution
- Identity conflict quarantine
- CRM-first persistence
- AI-powered outbound calling
- Secure webhook authentication
- Replay protection
- Event-ledger idempotency
- Multi-event call lifecycle processing
- User-only transcript extraction
- Deterministic opt-out detection
- Prompt-injection-resistant LLM analysis
- Structured AI qualification
- Lead scoring
- Intent classification
- Sentiment analysis
- Urgency detection
- Automated lifecycle management
- High-intent lead notifications
- Minimized audit payload storage
- Production-oriented failure handling
