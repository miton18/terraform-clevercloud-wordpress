output "wordpress_app_id" {
  description = "ID of the WordPress PHP application"
  value       = clevercloud_php.wordpress.id
}

output "mysql_database_id" {
  description = "ID of the MySQL database"
  value       = clevercloud_mysql.wordpress_db.id
}

output "cellar_id" {
  description = "ID of the Cellar storage"
  value       = clevercloud_cellar.wordpress_cellar.id
}
