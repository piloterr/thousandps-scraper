#!/usr/bin/env bash
# 1000PS Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/thousandps/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.1000ps.de/gebrauchtes-motorrad-3661036-kawasaki-meguro-s1
