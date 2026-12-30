#!/usr/bin/env bash
# Booking Destination Info API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./destination_info.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/destination/info" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.booking.com/city/fr/paris.fr.html
