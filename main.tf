data "aws_secretsmanager_secret" "datadog_api_key" {
  name = "datadog/apiKey"
}

data "aws_secretsmanager_secret_version" "datadog_api_key" {
  secret_id = data.aws_secretsmanager_secret.datadog_api_key.id
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda" {
  name               = "lambda_execution_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

resource "aws_iam_role_policy" "read_datadog" {
  name = "read-datadog-api-key"
  role = aws_iam_role.lambda.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action   = ["secretsmanager:GetSecretValue"]
        Effect   = "Allow"
        Resource = data.aws_secretsmanager_secret_version.datadog_api_key.arn
      },
    ]
  })
}

data "archive_file" "lambda" {
  type        = "zip"
  source_file = "${path.module}/lambda.py"
  output_path = "${path.module}/lambda.zip"
}

resource "aws_lambda_function" "lambda" {
  function_name    = "test-snapstart-terraform-deployment"
  role             = aws_iam_role.lambda.arn
  handler          = "datadog_lambda.handler.handler"
  runtime          = "python3.12"
  publish          = true
  filename         = data.archive_file.lambda.output_path
  source_code_hash = data.archive_file.lambda.output_base64sha256

  environment {
    variables = {
      DD_API_KEY_SECRET_ARN = data.aws_secretsmanager_secret_version.datadog_api_key.arn
      DD_ENV                = "dev"
      DD_LAMBDA_HANDLER     = "lambda.handler"
      DD_SERVICE            = "terraform-aws-snap-start-issue"
      DD_SITE               = "datadoghq.eu"
      DD_TRACE_ENABLED      = "true"
    }
  }

  snap_start {
    apply_on = "PublishedVersions"
  }

  layers = [
    "arn:aws:lambda:eu-west-1:464622532012:layer:Datadog-Python312:114",
    "arn:aws:lambda:eu-west-1:464622532012:layer:Datadog-Extension:47",
  ]
}

resource "aws_lambda_alias" "default" {
  name             = "snapstart"
  description      = "lambda alias"
  function_name    = aws_lambda_function.lambda.function_name
  function_version = aws_lambda_function.lambda.version
}
