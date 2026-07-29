#!/usr/bin/env bash

set -euo pipefail

OUTPUT_DIRECTORY="${1:-artifacts}"

echo "Starting dummy build..."

mkdir -p "$OUTPUT_DIRECTORY"

cat > "$OUTPUT_DIRECTORY/build-info.txt" <<EOF
repository=${GITHUB_REPOSITORY:-local}
commit_sha=${GITHUB_SHA:-local}
run_id=${GITHUB_RUN_ID:-local}
run_number=${GITHUB_RUN_NUMBER:-local}
built_at=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
EOF

echo "Dummy build completed."
echo "Output: $OUTPUT_DIRECTORY/build-info.txt"
