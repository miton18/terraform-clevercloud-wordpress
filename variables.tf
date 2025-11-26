variable "app_name" {
  description = "Name of the WordPress application"
  type        = string
  default     = "wordpress"
}

variable "fqdn" {
  description = "Fully Qualified Domain Name for the WordPress application"
  type        = string
}

variable "biggest_flavor" {
  description = "Biggest instance flavor (e.g., XS, S, M, L, XL)"
  type        = string
  default     = "S"
}

variable "smallest_flavor" {
  description = "Smallest instance flavor (e.g., XS, S, M, L, XL)"
  type        = string
  default     = "S"
}

variable "min_instance_count" {
  description = "Minimum number of instances"
  type        = number
  default     = 1
}

variable "max_instance_count" {
  description = "Maximum number of instances"
  type        = number
  default     = 1
}

variable "db_plan" {
  description = "MySQL database plan (e.g., dev, s_sml, m, l)"
  type        = string
  default     = "s_sml"
}
