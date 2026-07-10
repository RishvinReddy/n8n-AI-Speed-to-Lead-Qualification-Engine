#!/bin/bash
curl -X POST $N8N_WEBHOOK_URL/retell \\
  -H 'Content-Type: application/json' \\
  -H 'X-Retell-Signature: example-sig' \\
  -d @../payloads/webhook-event.example.json
