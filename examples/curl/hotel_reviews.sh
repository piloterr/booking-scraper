#!/usr/bin/env bash
# Booking Hotel Reviews API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./hotel_reviews.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/booking/hotel/reviews" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.booking.com/hotel/fr/elysee-montmartre.fr.html
