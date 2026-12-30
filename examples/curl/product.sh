#!/usr/bin/env bash
# Coolblue Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/coolblue/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.coolblue.nl/product/954607/philips-airfryer-xl-3000-serie-na332-00.html
