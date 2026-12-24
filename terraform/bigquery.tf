resource "google_bigquery_dataset" "dataset" {
  for_each = local.bg_datasets

  dataset_id                  = basename(each.value)
  friendly_name               = basename(each.value)
  description                 = basename(each.value)
  location                    = var.region
  # default_table_expiration_ms = 3600000

  access {
    role          = "roles/bigquery.dataOwner"
    user_by_email = google_service_account.bq_service_account.email
  }
}

resource "google_bigquery_table" "table" {
  for_each = local.bg_tables

  dataset_id = google_bigquery_dataset.dataset[basename(dirname(each.value))].dataset_id

  # each.key and each.value are identical here
  table_id = trimsuffix(basename(each.value), ".json")
  schema   = file("${path.module}/bq/${each.value}")
}

resource "google_bigquery_data_transfer_config" "cluster_sales_dts" {

  display_name           = "reporting-cluster-dts-${var.environment}-${var.region}"
  location               = var.region
  data_source_id         = "google_cloud_storage"
  schedule               = "every 24 hours"
  destination_dataset_id = google_bigquery_dataset.dataset["sales_data"].dataset_id
  service_account_name   = google_service_account.bq_service_account.email
  params = {

    file_format : "CSV",
    encoding : "UTF8",
    skip_leading_rows : "1",
    write_disposition : "APPEND",
    allow_jagged_rows : true,
    destination_table_name_template : "cluster_sales_data_staging",
    max_bad_records : "0",
    allow_quoted_newlines : true,
    field_delimiter : ";",
    data_path_template : "gs://cluster-data-staging-us-east1/*.csv"
  }

}