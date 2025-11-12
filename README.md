# Snap Start Terraform Provider Issue POC

This repo demonstrates [a timeout issue with the Terraform AWS provider](https://github.com/hashicorp/terraform-provider-aws/issues/43973) when attempting to deploy a lambda with snap start enabled.

## How to reproduce

You will need some AWS credentials + an AWS account.

Then run Terraform:

```sh
$ terraform init
$ terraform apply
```

Find that the lambda function deployment never completes:

```
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 00m10s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 00m20s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 00m30s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 00m40s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 00m50s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 01m00s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 01m10s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 01m20s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 01m30s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 01m40s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 01m50s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 02m00s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 02m10s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 02m20s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 02m30s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 02m40s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 02m50s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 03m00s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 03m10s elapsed]
aws_lambda_function.lambda: Still modifying... [id=test-snapstart-terraform-deployment, 03m20s elapsed]
```
