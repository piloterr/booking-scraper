#!/usr/bin/env bash
# Booking Hotel Info API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./hotel_info.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/hotel/info" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.booking.com/hotel/fr/elysee-montmartre.fr.html
