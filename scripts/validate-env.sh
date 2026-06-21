#!/bin/bash
# Validates required environment variables are set
set -euo pipefail

REQUIRED_VARS=(
    "AWS_ACCESS_KEY_ID"
    "AWS_SECRET_ACCESS_KEY"
    "AWS_DEFAULT_REGION"
    "DOCKER_REGISTRY"
    "K8S_CLUSTER_NAME"
)

MISSING=0
for VAR in "${REQUIRED_VARS[@]}"; do
    if [ -z "${!VAR:-}" ]; then
        echo "❌ Missing required variable: ${VAR}"
        MISSING=$((MISSING + 1))
    else
        echo "✓ ${VAR} is set"
    fi
done

if [ ${MISSING} -gt 0 ]; then
    echo "\n${MISSING} required variable(s) not set. Copy .env.example to .env and fill in values."
    exit 1
fi
echo "\n✓ All required environment variables are set"
