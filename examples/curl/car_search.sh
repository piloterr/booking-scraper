#!/usr/bin/env bash
# Booking Car Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./car_search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/car/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=Paris
