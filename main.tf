resource "clevercloud_php" "wordpress" {
  name               = var.app_name
  biggest_flavor     = var.biggest_flavor
  smallest_flavor    = var.smallest_flavor
  min_instance_count = var.min_instance_count
  max_instance_count = var.max_instance_count
  php_version        = "8"

  environment = {
    "WP_ENV"              = "production"
    "WP_HOME"             = "https://${var.fqdn}"
    "WP_SITEURL"          = "https://${var.fqdn}/wp"
    "CELLAR_ADDON_BUCKET" = clevercloud_cellar_bucket.wp_bucket.id
  }

  deployment {
    repository = "https://github.com/CleverCloud/wordpress-bedrock-example.git"
  }

  vhosts = [{
    fqdn = var.fqdn
  }]

  dependencies = [
    clevercloud_mysql.wordpress_db.id,
    clevercloud_cellar.wordpress_cellar.id
  ]
}

resource "clevercloud_mysql" "wordpress_db" {
  name = "${var.app_name}-db"
  plan = var.db_plan
}

resource "clevercloud_cellar" "wordpress_cellar" {
  name = "${var.app_name}-store"
}

resource "clevercloud_cellar_bucket" "wp_bucket" {
  cellar_id = clevercloud_cellar.wordpress_cellar.id
  id        = "wp.${clevercloud_cellar.wordpress_cellar.id}"
}
