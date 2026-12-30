#!/usr/bin/env bash
# RockAuto Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/rockauto/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode 'query=https://www.rockauto.com/en/moreinfo.php?pk=360657&cc=0&pt=5340'
