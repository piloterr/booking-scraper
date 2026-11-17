#!/usr/bin/env bash
# Booking Attraction Search API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./attraction_search.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/attraction/search" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.booking.com/attractions/searchresults/fr/paris.fr.html
