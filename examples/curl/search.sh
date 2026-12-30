#!/usr/bin/env bash
# RockAuto Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/rockauto/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=51515
