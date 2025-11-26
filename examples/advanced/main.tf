provider "clevercloud" {
  organisation = "orga_xxxxx"
}

module "wordpress" {
  source = "../../"

  # Application configuration
  app_name = "wordpress-production"
  fqdn     = "myblog.example.com"

  # Scaling configuration
  smallest_flavor    = "S"
  biggest_flavor     = "M"
  min_instance_count = 2
  max_instance_count = 4

  # Database configuration
  db_plan = "m"
}

output "wordpress_url" {
  description = "URL of your WordPress site"
  value       = module.wordpress.wordpress_url
}

output "app_id" {
  description = "CleverCloud application ID"
  value       = module.wordpress.wordpress_app_id
}

output "database_id" {
  description = "MySQL database ID"
  value       = module.wordpress.mysql_database_id
}

output "cellar_id" {
  description = "Cellar storage ID"
  value       = module.wordpress.cellar_id
}
