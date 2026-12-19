terraform {
  required_version = ">= 1.5.0"
}

module "application" {
  source = "../../modules/application"

  app_name      = "momo-api"
  environment   = "production"
  app_version   = "1.0.0"
  replica_count = 4
}

output "application_details" {
  value = module.application.application_details
}