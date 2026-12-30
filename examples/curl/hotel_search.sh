#!/usr/bin/env bash
# Booking Hotel Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./hotel_search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/hotel/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=Lisbon
