#!/bin/bash
# ============================================
# Upload test CSV to trigger the function
# ============================================

gsutil cp test_sales.csv gs://test-apex-gcp/incoming/

echo "File uploaded. Check BigQuery in ~30 seconds:"
echo "  SELECT * FROM gcpapexcourse.events.events LIMIT 10;"
