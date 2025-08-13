#!/bin/bash

# Create an S3 bucket for testing
export AWS_DEFAULT_REGION=us-east-1
export AWS_ACCESS_KEY_ID=test
export AWS_SECRET_ACCESS_KEY=test
export AWS_HOSTNAME=localstack
export AWS_BUCKET_NAME=python-index-test

# Delete and recreate the bucket to ensure it's empty
aws --endpoint-url=http://${AWS_HOSTNAME}:4566 s3 rb s3://${AWS_BUCKET_NAME}/ --force
aws --endpoint-url=http://${AWS_HOSTNAME}:4566 s3 mb s3://${AWS_BUCKET_NAME}/

python -m s3pypi upload \
    --s3-endpoint-url=http://${AWS_HOSTNAME}:4566 \
    --bucket ${AWS_BUCKET_NAME} \
    --prefix variants \
    --put-root-index \
    dummy_project_flit-0.0.1-py3-none-any-03e04d5e.whl