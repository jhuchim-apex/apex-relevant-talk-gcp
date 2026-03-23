# Cloud Functions + BigQuery Demo

Automated pipeline: a CSV file lands in a GCS bucket → Cloud Function triggers → data loads into BigQuery.

## Prerequisites

- Google Cloud project: `gcpapexcourse`
- GCS bucket: `test-apex-gcp`
- Google Cloud SDK installed (Cloud Shell has it by default)

## Files

```
cloud-function-demo/
├── main.py              # Cloud Function code
├── requirements.txt     # Python dependencies
├── setup.sh             # Enable APIs, IAM permissions, create BQ table
├── deploy.sh            # Deploy the Cloud Function
├── test.sh              # Upload test CSV to trigger the function
├── test_sales.csv       # Dummy data (1000 rows)
└── README.md
```

## How to run (step by step)

### 1. Initial setup (run once)

```bash
cd cloud-function-demo
chmod +x setup.sh deploy.sh test.sh
./setup.sh
```

This enables APIs, grants IAM permissions, and creates the BigQuery dataset + table.

### 2. Deploy the function

```bash
./deploy.sh
```

Wait for the deploy to finish (~1-2 min).

### 3. Test it

```bash
./test.sh
```

This uploads `test_sales.csv` to `gs://test-apex-gcp/incoming/`.

### 4. Verify in BigQuery

Wait ~30 seconds, then run:

```sql
SELECT * FROM `gcpapexcourse.events.events` LIMIT 10;
```

You should see the data from the CSV.

## How it works

1. `test_sales.csv` is uploaded to `gs://test-apex-gcp/incoming/`
2. GCS fires an event: "new file created"
3. Eventarc routes the event to the Cloud Function
4. The function reads the CSV and loads it into `gcpapexcourse.events.events`
5. Data is ready to query in BigQuery

## Cleanup

```bash
# Delete the function
gcloud functions delete load_csv --gen2 --region us-central1

# Delete the BQ table and dataset
bq rm -f gcpapexcourse:events.events
bq rm -f gcpapexcourse:events

# Delete test file from bucket
gsutil rm gs://test-apex-gcp/incoming/test_sales.csv
```
