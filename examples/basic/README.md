# Basic WordPress Example

This example demonstrates the minimal configuration needed to deploy WordPress on CleverCloud.

## Usage

1. Update the `organisation` in the provider configuration
2. Set your desired FQDN
3. Run Terraform:

```bash
terraform init
terraform plan
terraform apply
```

## What This Creates

- A PHP application running WordPress
- A MySQL database (s_sml plan)
- A Cellar bucket for media storage
- Single instance (S flavor)

## Accessing Your Site

After deployment, your WordPress site will be available at the FQDN you specified.
