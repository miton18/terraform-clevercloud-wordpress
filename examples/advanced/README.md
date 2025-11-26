# Advanced WordPress Example

This example demonstrates a production-ready WordPress deployment with:

- Auto-scaling (2-4 instances)
- Larger database plan
- Multiple instance sizes

## Usage

1. Update the `organisation` in the provider configuration
2. Set your desired FQDN and URLs
3. Adjust scaling parameters based on your needs
4. Run Terraform:

```bash
terraform init
terraform plan
terraform apply
```

## Features

- **Scaling**: 2-4 instances with S-M flavor range
- **Database**: Medium plan for better performance

## Cost Considerations

This configuration uses more resources than the basic example:
- Medium database plan
- Multiple instances
- Larger instance flavors

Adjust the configuration based on your traffic and budget requirements.
