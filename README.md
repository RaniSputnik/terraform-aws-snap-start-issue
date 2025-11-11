# Snap Start Terraform Provider Issue POC

This repo demonstrates [a timeout issue with the Terraform AWS provider](https://github.com/hashicorp/terraform-provider-aws/issues/43973) when attempting to deploy a lambda with snap start enabled.

## How to reproduce

You will need some AWS credentials + an AWS account.

Then run Terraform:

```sh
$ terraform init
$ terraform apply
```
