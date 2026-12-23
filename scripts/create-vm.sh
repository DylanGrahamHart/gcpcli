#!/usr/bin/env bash
set -euo pipefail

PROJECT_ID="${1:-zbm-devbox}"
ZONE="${2:-us-east1-b}"
INSTANCE_NAME="${3:-goodpiggles}"

gcloud config set project "${PROJECT_ID}"

gcloud compute instances create "${INSTANCE_NAME}" \
  --zone="${ZONE}" \
  --machine-type=e2-medium \
  --image-family=debian-12 \
  --image-project=debian-cloud \
  --boot-disk-size=30GB \
  --boot-disk-type=pd-balanced \
  --tags=http-server,https-server \
  --scopes=https://www.googleapis.com/auth/cloud-platform


