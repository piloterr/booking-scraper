#!/usr/bin/env bash
# Booking Attraction Info API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./attraction_info.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/attraction/info" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.booking.com/attractions/fr/pre4ksvwxdrd-seine-river-sightseeing-cruise.fr.html
