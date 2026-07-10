#!/bin/bash
curl -X POST $N8N_WEBHOOK_URL/lead \\
  -H 'Content-Type: application/json' \\
  -d @../payloads/lead-submission.example.json
