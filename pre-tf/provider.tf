provider "google" {
  project     = "reporting-${var.environment}-${var.region}"
  region      = var.region

  default_labels = {
    environment = var.environment
    project = "reporting"
  }
}