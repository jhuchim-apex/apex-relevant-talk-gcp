#!/bin/bash
# ============================================
# Deploy Cloud Function (Gen 2)
# ============================================

gcloud functions deploy load_csv \
  --gen2 \
  --runtime python312 \
  --region us-central1 \
  --source . \
  --entry-point load_csv \
  --trigger-event-filters="type=google.cloud.storage.object.v1.finalized" \
  --trigger-event-filters="bucket=test-apex-gcp"

echo "Function deployed."
