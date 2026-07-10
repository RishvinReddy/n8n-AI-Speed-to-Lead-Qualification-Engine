# Webhook Events Table Schema

| Field | Type | Purpose |
|-------|------|---------|
| Event Key | Single line text, primary | Idempotency key |
| Call ID | Single line text | Correlation |
| Event Type | Single select/text | Routing |
| Event Timestamp | Date/time | Provider event time |
| Received At | Date/time | Local ingestion time |
| Processing Started At | Date/time | Operations |
| Processed At | Date/time | Completion |
| Status | Single select | Tracking |
| Retry Count | Number | Recovery |
| Error | Long text | Diagnostics |
| Payload Hash | Single line text | Audit/integrity |
| Workflow Version | Single line text | Debugging |

## Recommended Statuses
- Received
- Processing
- Processed
- Failed
- Ignored
