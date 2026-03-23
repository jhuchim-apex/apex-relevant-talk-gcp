import functions_framework
from google.cloud import bigquery


@functions_framework.cloud_event
def load_csv(cloud_event):
    data = cloud_event.data
    bucket = data["bucket"]
    name = data["name"]

    # Only process CSV files inside the "incoming/" folder
    if not name.startswith("incoming/") or not name.endswith(".csv"):
        print(f"Skipping: {name}")
        return

    client = bigquery.Client()
    uri = f"gs://{bucket}/{name}"
    table_id = "gcpapexcourse.events.events"

    job_config = bigquery.LoadJobConfig(
        source_format=bigquery.SourceFormat.CSV,
        skip_leading_rows=1,
        autodetect=True,
    )

    client.load_table_from_uri(
        uri, table_id, job_config=job_config
    ).result()

    print(f"Loaded {name} into {table_id}")
