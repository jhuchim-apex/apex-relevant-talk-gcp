#!/bin/bash
# ============================================
# Step 1: Enable required APIs
# ============================================

gcloud services enable \
  cloudfunctions.googleapis.com \
  cloudbuild.googleapis.com \
  run.googleapis.com \
  eventarc.googleapis.com \
  pubsub.googleapis.com \
  bigquery.googleapis.com \
  storage.googleapis.com \
  artifactregistry.googleapis.com \
  --project=gcpapexcourse

echo "APIs enabled."

# ============================================
# Step 2: Grant IAM permissions
# ============================================

PROJECT_NUMBER=$(gcloud projects describe gcpapexcourse --format="value(projectNumber)")

# Eventarc service account needs access to the bucket
gsutil iam ch \
  serviceAccount:service-${PROJECT_NUMBER}@gcp-sa-eventarc.iam.gserviceaccount.com:roles/storage.admin \
  gs://test-apex-gcp

# GCS service account needs Pub/Sub publisher role
gcloud projects add-iam-policy-binding gcpapexcourse \
  --member="serviceAccount:service-${PROJECT_NUMBER}@gs-project-accounts.iam.gserviceaccount.com" \
  --role="roles/pubsub.publisher"

echo "IAM permissions granted."

# ============================================
# Step 3: Create BigQuery dataset and table
# ============================================

bq mk --dataset gcpapexcourse:events

bq mk --table \
  gcpapexcourse:events.events \
  order_id:INTEGER,product:STRING,quantity:INTEGER,price:FLOAT

echo "BigQuery dataset and table created."
