# Open Volify Site

Marketing, product, and community pages for [open-volify.org](https://open-volify.org/).

This is a separate repo from [open-volify](https://github.com/bradyvolk/open-volify), the self-hostable platform itself — this repo is just the public-facing site, split out to keep the platform repo focused on the product.

## Dev Commands

```bash
nvm use            # use the correct Node version
bun install         # install dependencies
bun run dev         # start the dev server at http://localhost:3002
bun run build       # build to dist/
```

## Deploying

```bash
export S3_BUCKET_NAME=$(terraform -chdir=terraform output -raw s3_bucket_name)
export CLOUDFRONT_DISTRIBUTION_ID=$(terraform -chdir=terraform output -raw cloudfront_distribution_id)
./deploy.sh
```
