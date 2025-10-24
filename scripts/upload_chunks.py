import boto3
import json
import os

# AWS Configuration
s3_bucket = 'my-chunk-bucket'
sqs_queue_url = 'https://sqs.<region>.amazonaws.com/<account-id>/chunk-queue'
chunk_size = 1024 * 1024  # 1 MB

s3 = boto3.client('s3')
sqs = boto3.client('sqs')

# File to upload
file_path = 'sample_data/large_file.txt'

# Upload chunks and send SQS messages
with open(file_path, 'rb') as f:
    chunk_number = 1
    while chunk := f.read(chunk_size):
        chunk_key = f'chunks/part_{chunk_number}'
        s3.put_object(Bucket=s3_bucket, Key=chunk_key, Body=chunk)
        message = json.dumps({'bucket': s3_bucket, 'key': chunk_key})
        sqs.send_message(QueueUrl=sqs_queue_url, MessageBody=message)
        print(f'Uploaded and queued chunk {chunk_number}')
        chunk_number += 1
