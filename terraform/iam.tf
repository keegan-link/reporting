
##
# DTS Service Account 
##
resource "google_service_account" "bq_service_account" {
  account_id = "reporting-${var.environment}-${var.region}"

}

resource "google_project_iam_member" "sa_user" {
  project = "reporting-${var.environment}-${var.region}"
  role    = "roles/iam.serviceAccountTokenCreator"
  member  = "serviceAccount:${google_service_account.bq_service_account.email}"
}

resource "google_project_iam_member" "bq_data_editor" {
  project = "reporting-${var.environment}-${var.region}"
  role    = "roles/bigquery.dataEditor"
  member  = "serviceAccount:${google_service_account.bq_service_account.email}"
}

resource "google_project_iam_member" "dts_account_storage_viewer" {
  project = "reporting-${var.environment}-${var.region}"
  role    = "roles/storage.viewer"
  member  = "serviceAccount:${google_service_account.bq_service_account.email}"
}

resource "google_project_iam_member" "dts_account_storage_object_viewer" {
  project = "reporting-${var.environment}-${var.region}"
  role    = "roles/storage.objectViewer"
  member  = "serviceAccount:${google_service_account.bq_service_account.email}"
}


##
# Default DTS level service account IAM permissions,  needed to activate DTS services in gcp
##

resource "google_project_iam_member" "dts_account_service_token" {
  project = "reporting-${var.environment}-${var.region}"
  role   = "roles/iam.serviceAccountTokenCreator"
  member = "serviceAccount:service-${google_project.reporting.number}@gcp-sa-bigquerydatatransfer.iam.gserviceaccount.com"
}

resource "google_project_iam_member" "dts_account_bq_editor" {
  project = "reporting-${var.environment}-${var.region}"
  role    = "roles/bigquery.dataEditor"
  member = "serviceAccount:service-${google_project.reporting.number}@gcp-sa-bigquerydatatransfer.iam.gserviceaccount.com"
}

resource "google_project_iam_member" "dts_account_job_user" {
  project = "reporting-${var.environment}-${var.region}"
  role    = "roles/bigquery.jobUser"
  member = "serviceAccount:service-${google_project.reporting.number}@gcp-sa-bigquerydatatransfer.iam.gserviceaccount.com"
}

