#!/bin/bash
set -e

PROJECT_ID="${GOOGLE_CLOUD_PROJECT:-$(gcloud config get-value project 2>/dev/null)}"
PROJECT_ID="${PROJECT_ID:-YOUR_PROJECT_ID}"
REGION="us-central1"
SERVICE_NAME="streetview-imagery-insights-mcp"
SERVICE_ACCOUNT_EMAIL="${SERVICE_ACCOUNT_EMAIL:-YOUR_SERVICE_ACCOUNT_EMAIL}"
ALLOWED_INGRESS="${ALLOWED_INGRESS:-all}"

echo "Building container and deploying to Cloud Run service: ${SERVICE_NAME} (project: ${PROJECT_ID})..."
gcloud beta run deploy "${SERVICE_NAME}" \
  --source . \
  --project "${PROJECT_ID}" \
  --region "${REGION}" \
  --no-allow-unauthenticated \
  --service-account=$SERVICE_ACCOUNT_EMAIL \
  --port 8080 \
  --ingress=$ALLOWED_INGRESS \
  --quiet

echo "Deployment complete!"
