#!/usr/bin/env bash
# Booking Countries API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./destination_countries.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/destination/countries" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode language=fr
