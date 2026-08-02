#!/bin/bash
set -e

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

AWS_PROFILE="${AWS_PROFILE:-brady-personal}"
AWS_REGION="${AWS_REGION:-us-east-1}"
S3_BUCKET_NAME="${S3_BUCKET_NAME}"
CLOUDFRONT_DISTRIBUTION_ID="${CLOUDFRONT_DISTRIBUTION_ID}"

if [ -z "$S3_BUCKET_NAME" ] || [ -z "$CLOUDFRONT_DISTRIBUTION_ID" ]; then
    echo -e "${RED}Error: Required environment variables not set${NC}"
    echo "Set the following from terraform output:"
    echo "  export S3_BUCKET_NAME=\$(terraform -chdir=terraform output -raw s3_bucket_name)"
    echo "  export CLOUDFRONT_DISTRIBUTION_ID=\$(terraform -chdir=terraform output -raw cloudfront_distribution_id)"
    exit 1
fi

echo -e "${BLUE}=================================${NC}"
echo -e "${BLUE}Open Volify Site Deployment${NC}"
echo -e "${BLUE}=================================${NC}"
echo ""

echo -e "${GREEN}Building site...${NC}"
bun run build

echo -e "${GREEN}Syncing to S3...${NC}"
aws s3 sync dist s3://$S3_BUCKET_NAME --delete --profile $AWS_PROFILE

echo -e "${GREEN}Invalidating CloudFront cache...${NC}"
aws cloudfront create-invalidation \
    --distribution-id $CLOUDFRONT_DISTRIBUTION_ID \
    --paths "/*" \
    --no-cli-pager \
    --profile $AWS_PROFILE

echo -e "${GREEN}✓ Deployment complete!${NC}"
