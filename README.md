# Terraform CleverCloud WordPress Module

Terraform module to deploy a production-ready WordPress application on CleverCloud with MySQL database and object storage.

## Features

- 🚀 Full WordPress deployment on CleverCloud PHP runtime
- 🗄️ MySQL database provisioning
- 📦 Cellar (S3-compatible) object storage for media files
- 🔧 Configurable instance flavors and scaling
- 🌐 Custom domain support
- 🔒 Optional network group isolation
- ⚙️ Customizable environment variables

## Usage

### Basic Example

```hcl
module "wordpress" {
  source = "CleverCloud/wordpress/clevercloud"

  fqdn = "myblog.example.com"

  app_name = "my-wordpress-blog"
  db_plan  = "s_sml"
}
```

### Advanced Example

```hcl
module "wordpress" {
  source = "CleverCloud/wordpress/clevercloud"

  # Application settings
  app_name = "my-wordpress-blog"
  fqdn     = "myblog.example.com"

  # Instance sizing
  smallest_flavor    = "S"
  biggest_flavor     = "M"
  min_instance_count = 1
  max_instance_count = 3

  # Database configuration
  db_plan = "m"
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| clevercloud | >= 1.6.0 |

## Providers

| Name | Version |
|------|---------|
| clevercloud | >= 1.6.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| fqdn | Fully Qualified Domain Name for the WordPress application | `string` | n/a | yes |
| app_name | Name of the WordPress application | `string` | `"wordpress"` | no |
| biggest_flavor | Biggest instance flavor (XS, S, M, L, XL) | `string` | `"S"` | no |
| smallest_flavor | Smallest instance flavor (XS, S, M, L, XL) | `string` | `"S"` | no |
| min_instance_count | Minimum number of instances | `number` | `1` | no |
| max_instance_count | Maximum number of instances | `number` | `1` | no |
| db_plan | MySQL database plan (dev, s_sml, m, l) | `string` | `"s_sml"` | no |

## Outputs

| Name | Description |
|------|-------------|
| wordpress_app_id | ID of the WordPress PHP application |
| mysql_database_id | ID of the MySQL database |
| cellar_id | ID of the Cellar storage |

## WordPress Repository

This module always uses the [CleverCloud WordPress Bedrock example](https://github.com/CleverCloud/wordpress-bedrock-example) repository for deployment.

## Provider Configuration

Before using this module, configure the CleverCloud provider:

```hcl
provider "clevercloud" {
  organisation = "orga_xxxxx"
}
```
