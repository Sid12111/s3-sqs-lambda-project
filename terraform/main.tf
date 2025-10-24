provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "chunk_bucket" {
  bucket = "my-chunk-bucket"
  acl    = "private"
}

resource "aws_sqs_queue" "chunk_queue" {
  name = "chunk-queue"
}

resource "aws_iam_role" "lambda_role" {
  name = "lambda-sqs-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_policy_attach" {
  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

resource "aws_lambda_function" "process_chunks" {
  function_name = "process-chunks"
  runtime       = "python3.11"
  handler       = "process_chunks_lambda.lambda_handler"
  role          = aws_iam_role.lambda_role.arn

  filename         = "lambda_function.zip" # Zip your Lambda code
  source_code_hash = filebase64sha256("lambda_function.zip")

  environment {
    variables = {}
  }
}

resource "aws_lambda_event_source_mapping" "sqs_trigger" {
  event_source_arn = aws_sqs_queue.chunk_queue.arn
  function_name    = aws_lambda_function.process_chunks.arn
}
