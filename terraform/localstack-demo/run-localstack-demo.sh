#!/bin/bash
set -euo pipefail

echo "=== LocalStack Terraform Demo ==="
echo ""

# === Critical environment variables for LocalStack ===
export AWS_ENDPOINT_URL="http://localhost:4566"
export AWS_S3_ENDPOINT="http://localhost:4566"
export AWS_IAM_ENDPOINT="http://localhost:4566"
export AWS_DEFAULT_REGION="us-east-1"

# This is the one that was still missing
export AWS_S3_FORCE_PATH_STYLE=true
export AWS_S3_USE_PATH_STYLE=true

echo ">>> Cleaning up old resources..."
awslocal iam delete-role --role-name demo-execution-role 2>/dev/null || true

echo ""
echo ">>> terraform init..."
terraform init -input=false -reconfigure

echo ""
echo ">>> terraform plan..."
terraform plan \
  -var="localstack_endpoint=http://localhost:4566" \
  -out=tfplan \
  -input=false \
  -no-color

echo ""
echo ">>> terraform apply..."
terraform apply -auto-approve tfplan -no-color

echo ""
echo "=== Done ==="
terraform output -no-color