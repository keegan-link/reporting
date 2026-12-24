resource "google_project_iam_member" "bq_admin" {
  project = "reporting-staging-us-east1"
  role    = "roles/bigquery.dataOwner"
  member  = "user:brewery@kahnawakebrewing.com"
}