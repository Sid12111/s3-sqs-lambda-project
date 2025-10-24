# S3 File Chunk Processor with SQS & Lambda

## Overview
This project demonstrates uploading large files to S3 in chunks, sending chunk metadata to SQS, and processing each chunk via AWS Lambda.

## Project Structure
- `scripts/upload_chunks.py` - Splits file, uploads to S3, sends SQS messages.
- `scripts/process_chunks_lambda.py` - Lambda function to process chunks.
- `terraform/` - Optional IaC for S3, SQS, Lambda, and IAM setup.
- `sample_data/` - Example file for testing.

## Steps
1. Configure AWS credentials.
2. Run `upload_chunks.py` to upload file chunks and enqueue messages.
3. Deploy Lambda function and configure SQS trigger (via Terraform or console).
4. Lambda automatically processes chunks as messages arrive.

## Key Benefits
- Handles large files efficiently.
- Fully serverless and scalable architecture.
- Demonstrates S3, SQS, and Lambda integration.
