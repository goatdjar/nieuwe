export STATE_BUCKET="org-tfstate-dev-${AWS_ACCOUNT_ID}"

aws s3api create-bucket \
    --bucket "$STATE_BUCKET" \
    --region "$AWS_REGION" \
    --create-bucket-configuration LocationConstraint="$AWS_REGION"

aws s3api put-bucket-versioning \
    --bucket "$STATE_BUCKET" \
    --versioning-configuration Status=Enabled

aws s3api put-bucket-encryption \
    --bucket "$STATE_BUCKET" \
    --server-side-encryption-configuration \
    '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'

aws s3api put-public-access-block \
    --bucket "$STATE_BUCKET" \
    --public-access-block-configuration \
    "BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true"

aws s3api put-bucket-policy \
    --bucket "$STATE_BUCKET" \
    --policy "{
    \"Version\":\"2012-10-17\",
    \"Statement\":[{
      \"Sid\":\"DenyInsecureTransport\",
      \"Effect\":\"Deny\",
      \"Principal\":\"*\",
      \"Action\":\"s3:*\",
      \"Resource\":[\"arn:aws:s3:::${STATE_BUCKET}\",\"arn:aws:s3:::${STATE_BUCKET}/*\"],
      \"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}}
    }]
  }"
