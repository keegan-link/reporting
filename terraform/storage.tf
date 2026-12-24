resource "google_storage_bucket" "cluster_bucket" {
  name          = "cluster-data-${var.environment}-${var.region}" # Must be globally unique across all of GCP
  location      = upper(var.region)                               # Multi-region or single region (e.g., "us-central1")
  storage_class = "STANDARD"                                      # Best for frequently accessed data

  # Recommended security settings
  uniform_bucket_level_access = true # Enables uniform IAM permissions instead of fine-grained ACLs

  # Optional: Prevents accidental deletion if the bucket contains objects
  force_destroy = false
}