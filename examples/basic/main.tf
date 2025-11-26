provider "clevercloud" {
  # Set your organisation ID
  # You can also use CLEVERCLOUD_ORGANISATION environment variable
  organisation = "orga_xxxxx"
}

module "wordpress" {
  source = "../../"

  # Required: Your domain name
  fqdn = "myblog.example.com"

  # Application name
  app_name = "my-wordpress"

  # Database plan (dev, s_sml, m, l)
  db_plan = "s_sml"

  # Instance sizing
  smallest_flavor = "S"
  biggest_flavor  = "S"
}

output "wordpress_url" {
  description = "URL of your WordPress site"
  value       = module.wordpress.wordpress_url
}

output "app_id" {
  description = "CleverCloud application ID"
  value       = module.wordpress.wordpress_app_id
}
