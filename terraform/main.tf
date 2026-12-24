locals {

  #Services to Activate for the Project
  gcp_services = [
    "bigquery.googleapis.com"
  ]

  # List of all the BigQuery Tables to create
  bg_tables = fileset("${path.module}/bq/", "**/*.json")

  #List of datasets to Create in BigQuery
  bg_datasets = toset([
    for path_str in local.bg_tables : dirname(path_str)
  ])
}

resource "google_project_service" "gcp_services" {
  for_each = toset(local.gcp_services)

  project            = "reporting-${var.environment}-${var.region}"
  service            = each.key
  disable_on_destroy = false
}


resource "google_project" "reporting" {
  name       = "Reporting ${var.environment}"
  project_id = "reporting-${var.environment}-${var.region}"
  org_id     = var.org_id

  billing_account = data.google_billing_account.billing_account.id
}