resource "terraform_data" "application" {
  input = {
    name          = var.app_name
    environment   = var.environment
    version       = var.app_version
    replica_count = var.replica_count
  }
}