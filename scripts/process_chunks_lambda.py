import boto3
import json

s3 = boto3.client('s3')

def lambda_handler(event, context):
    for record in event['Records']:
        message = json.loads(record['body'])
        bucket = message['bucket']
        key = message['key']
        
        obj = s3.get_object(Bucket=bucket, Key=key)
        data = obj['Body'].read()
        
        # Process the chunk (example: just print size)
        print(f'Processed {key} with size {len(data)} bytes')
    
    return {'status': 'success'}
