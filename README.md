<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Booking Scraper API by Piloterr – scrape Booking data as JSON" width="100%"></a>
</p>

# Booking Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Booking Scraper API** lets you extract public data from Booking as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Booking Attraction Info API** — One Booking.com attraction page.
- **Booking Attraction Search API** — Things to do on Booking.com for a city or an attractions search URL.
- **Booking Car Search API** — Car rental city rates and suppliers from Booking.com cars pages.
- **Booking Countries API** — Booking.com country index with hotel counts.
- **Booking Destination API** — Booking hub for a country, region, city, district, landmark or airport URL.
- **Booking Flight Search API** — Flight offers for an IATA pair such as PAR-LON, or a Booking flights URL.
- **Booking Hotel Info API** — Property page: description, facilities, coordinates and photos for a Booking hotel URL.
- **Booking Hotel Reviews API** — Guest comments for a Booking hotel URL.
- **Booking Hotel Search API** — Search Booking.com stays by city name, or by a city, region, district, landmark, airport or search URL.
- **Booking Location Search API** — Autocomplete a place name, or a Booking city URL such as https://www.booking.com/city/fr/paris.fr.html.

Use it for price tracking, review and reputation monitoring, local market research or logistics tracking.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Booking Attraction Info API](#booking-attraction-info-api) | `/v2/booking/attraction/info` | 300 | One Booking.com attraction page. |
| [Booking Attraction Search API](#booking-attraction-search-api) | `/v2/booking/attraction/search` | 300 | Things to do on Booking.com for a city or an attractions search URL. |
| [Booking Car Search API](#booking-car-search-api) | `/v2/booking/car/search` | 300 | Car rental city rates and suppliers from Booking.com cars pages. |
| [Booking Countries API](#booking-countries-api) | `/v2/booking/destination/countries` | 300 | Booking.com country index with hotel counts. |
| [Booking Destination API](#booking-destination-api) | `/v2/booking/destination/info` | 300 | Booking hub for a country, region, city, district, landmark or airport URL. |
| [Booking Flight Search API](#booking-flight-search-api) | `/v2/booking/flight/search` | 300 | Flight offers for an IATA pair such as PAR-LON, or a Booking flights URL. On an IATA pair, dates are optional. A flights URL is fetched as-is and dates are not applied. |
| [Booking Hotel Info API](#booking-hotel-info-api) | `/v2/booking/hotel/info` | 300 | Property page |
| [Booking Hotel Reviews API](#booking-hotel-reviews-api) | `/v2/booking/hotel/reviews` | 300 | Guest comments for a Booking hotel URL. Featured reviews on the property page are used when the review list is not rendered. |
| [Booking Hotel Search API](#booking-hotel-search-api) | `/v2/booking/hotel/search` | 300 | Search Booking.com stays by city name, or by a city, region, district, landmark, airport or search URL. A hotel page URL belongs on hotel info. |
| [Booking Location Search API](#booking-location-search-api) | `/v2/booking/location/search` | 300 | Autocomplete a place name, or a Booking city URL such as https |

## Table of contents

- [How it works](#how-it-works)
- [Booking Attraction Info API](#booking-attraction-info-api)
- [Booking Attraction Search API](#booking-attraction-search-api)
- [Booking Car Search API](#booking-car-search-api)
- [Booking Countries API](#booking-countries-api)
- [Booking Destination API](#booking-destination-api)
- [Booking Flight Search API](#booking-flight-search-api)
- [Booking Hotel Info API](#booking-hotel-info-api)
- [Booking Hotel Reviews API](#booking-hotel-reviews-api)
- [Booking Hotel Search API](#booking-hotel-search-api)
- [Booking Location Search API](#booking-location-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Booking Attraction Info API

One Booking.com attraction page.

`GET | POST https://api.piloterr.com/v2/booking/attraction/info` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Attraction URL under /attractions/, not a search-results URL. |
| `language` | string | — | Optional. Default en-gb. |
| `currency` | string | — | Optional. Default USD. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/attraction/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.booking.com/attractions/fr/pre4ksvwxdrd-seine-river-sightseeing-cruise.fr.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingAttractionInfo = {
  url?: string;
  name?: string;
  image?: string;
  price?: number;
  rating?: number;
  address?: unknown;
  currency?: string;
  duration?: unknown;
  description?: unknown;
  review_count?: number;
  review_label?: string;
  price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.booking.com/attractions/fr/pre4ksvwxdrd-seine-river-sightseeing-cruise.fr.html",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/attraction/info?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingAttractionInfo;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/attraction/info
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.booking.com/attractions/fr/pre4ksvwxdrd-seine-river-sightseeing-cruise.fr.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.booking.com/attractions/fr/pre4ksvwxdrd-seine-river-sightseeing-cruise.fr.html",
  "name": "Croisière touristique Paris Seine avec commentaires par Bateaux Parisiens",
  "image": "https://cf.bstatic.com/xdata/images/xphoto/max1200/134464492.webp?k=664cde36f2f9020434de24644142140f0866d6d0f77b907751762acf1a031d61&o=",
  "price": 18,
  "rating": 8.6,
  "address": null,
  "currency": "EUR",
  "duration": null,
  "description": null,
  "review_count": 5962,
  "review_label": "Commentaires",
  "price_display": "18 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `name` | string |  |
| `image` | string |  |
| `price` | integer |  |
| `rating` | number |  |
| `address` | null |  |
| `currency` | string |  |
| `duration` | null |  |
| `description` | null |  |
| `review_count` | integer |  |
| `review_label` | string |  |
| `price_display` | string |  |

## Booking Attraction Search API

Things to do on Booking.com for a city or an attractions search URL.

`GET | POST https://api.piloterr.com/v2/booking/attraction/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. City name or attractions search URL. |
| `language` | string | — | Optional. Default en-gb. |
| `currency` | string | — | Optional. Default USD. |
| `page` | number | — | Optional. Default 1. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/attraction/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.booking.com/attractions/searchresults/fr/paris.fr.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingAttractionSearch = {
  results?: {
    url?: string;
    city?: unknown;
    name?: string;
    image?: string;
    price?: number;
    rating?: number;
    currency?: string;
    review_count?: number;
    review_label?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "https://www.booking.com/attractions/searchresults/fr/paris.fr.html",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/attraction/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingAttractionSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/attraction/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.booking.com/attractions/searchresults/fr/paris.fr.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.booking.com/attractions/fr/pre4ksvwxdrd-seine-river-sightseeing-cruise.fr.html",
      "city": null,
      "name": "Croisière touristique Paris Seine avec commentaires par Bateaux Parisiens",
      "image": "https://r-xx.bstatic.com/xdata/images/xphoto/216x216/134464492.webp?k=664cde36f2f9020434de24644142140f0866d6d0f77b907751762acf1a031d61&o=",
      "price": 18,
      "rating": 8.6,
      "currency": "EUR",
      "review_count": 5962,
      "review_label": "Commentaires",
      "price_display": "À partir de € 18 Tarif actuel : à partir de € 18."
    },
    {
      "url": "https://www.booking.com/attractions/fr/prjyfitkuhfz-one-day-admission-to-disneylandr-paris.fr.html",
      "city": null,
      "name": "Billets d’entrée pour les parcs Disneyland® Paris",
      "image": "https://r-xx.bstatic.com/xdata/images/xphoto/216x216/322563497.webp?k=bfbb4511f27ba497091230f512094ad57b7615282a051ab85fa65423ed27bbb8&o=",
      "price": 54,
      "rating": 9,
      "currency": "EUR",
      "review_count": 7408,
      "review_label": "Commentaires",
      "price_display": "À partir de € 54 Tarif actuel : à partir de € 54."
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 25,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].city` | null |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rating` | number |  |
| `results[].currency` | string |  |
| `results[].review_count` | integer |  |
| `results[].review_label` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Booking Car Search API

Car rental city rates and suppliers from Booking.com cars pages.

`GET | POST https://api.piloterr.com/v2/booking/car/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. City name or a Booking cars URL. The value sent is the city or the page URL. |
| `pick_up` | string | — | Optional. Send only together with drop_off. |
| `drop_off` | string | — | Optional. Required only when pick_up is set, and it must be after pick_up. |
| `language` | string | — | Optional. Default en-gb. |
| `currency` | string | — | Optional. Default USD. |
| `page` | number | — | Optional. Default 1. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/car/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Paris",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingCarSearch = {
  results?: {
    car?: string;
    url?: string;
    price?: number;
    currency?: string;
    supplier?: unknown;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "Paris",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/car/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingCarSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/car/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Paris"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "car": "Paris",
      "url": "https://www.booking.com/cars/city/fr/paris.fr.html",
      "price": 67.41,
      "currency": "EUR",
      "supplier": null,
      "price_display": "Paris 307 agences de location de voitures Tarif moyen par jour : € 67,41"
    },
    {
      "car": "Aéroport de Paris - Roissy - Charles-de-Gaulle",
      "url": "https://www.booking.com/cars/airport/fr/cdg.fr.html",
      "price": 65.64,
      "currency": "EUR",
      "supplier": null,
      "price_display": "Aéroport de Paris - Roissy - Charles-de-Gaulle 99 agences de location de voitures Tarif moyen par jour : € 65,64"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 25,
    "total_pages": 1,
    "total_results": 4
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].car` | string |  |
| `results[].url` | string |  |
| `results[].price` | number |  |
| `results[].currency` | string |  |
| `results[].supplier` | null |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Booking Countries API

Booking.com country index with hotel counts.

`GET | POST https://api.piloterr.com/v2/booking/destination/countries` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `language` | string | — | Optional. Default en-gb. |
| `page` | number | — | Optional. Default 1. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/destination/countries",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "language": "fr",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingCountries = {
  results?: {
    url?: string;
    name?: string;
    country_code?: string;
    hotels_count?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "language": "fr",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/destination/countries?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingCountries;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/destination/countries
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"language": "fr"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.booking.com/country/ba.fr.html",
      "name": "Bosnie-Herzégovine",
      "country_code": "ba",
      "hotels_count": 17956
    },
    {
      "url": "https://www.booking.com/country/gi.fr.html",
      "name": "Gibraltar",
      "country_code": "gi",
      "hotels_count": 220
    }
  ],
  "pagination": {
    "next": "https://www.booking.com/country.fr.html?offset=25",
    "page": 1,
    "per_page": 25,
    "total_pages": 8,
    "total_results": 195
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].country_code` | string |  |
| `results[].hotels_count` | integer |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Booking Destination API

Booking hub for a country, region, city, district, landmark or airport URL.

`GET | POST https://api.piloterr.com/v2/booking/destination/info` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Country, region, city, district, landmark or airport URL. |
| `language` | string | — | Optional. Default en-gb. |
| `page` | number | — | Optional. Default 1. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/destination/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.booking.com/city/fr/paris.fr.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingDestination = {
  url?: string;
  kind?: string;
  name?: string;
  results?: {
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    stars?: number;
    address?: string;
    currency?: string;
    hotel_id?: string;
    review_count?: number;
    review_label?: string;
    review_score?: number;
    price_display?: string;
  }[];
  children?: {
    url?: string;
    kind?: string;
    name?: string;
    hotels_count?: unknown;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
  country_code?: string;
  hotels_count?: number;
};

const params = new URLSearchParams({
  "query": "https://www.booking.com/city/fr/paris.fr.html",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/destination/info?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingDestination;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/destination/info
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.booking.com/city/fr/paris.fr.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.booking.com/city/fr/paris.fr.html",
  "kind": "city",
  "name": "Recherchez des hôtels à Paris",
  "results": [
    {
      "url": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
      "name": "Hotel Elysée Montmartre",
      "image": "https://cf.bstatic.com/xdata/images/hotel/270x200/727407309.jpg?k=e4975a801d56b4506ef15a36f03bfcbce355fd7fd7c1cd03295b9fddb54e1863&o=",
      "price": 313,
      "stars": 4,
      "address": "Hôtel à Paris (18e arr.)",
      "currency": "EUR",
      "hotel_id": "elysee-montmartre",
      "review_count": 495,
      "review_label": "Hotel",
      "review_score": 9.2,
      "price_display": "À partir de € 313 par nuit"
    },
    {
      "url": "https://www.booking.com/hotel/fr/sax-paris-lxr-hotels-resorts.fr.html",
      "name": "Hotel SAX Paris, LXR Hotels & Resorts",
      "image": "https://cf.bstatic.com/xdata/images/hotel/270x200/930596391.jpg?k=59512ef602164732872dcc507134f1e6de8710a11ebdda9f329ba01c28402f34&o=",
      "price": 561,
      "stars": 5,
      "address": "Hôtel à Paris (7e arr.)",
      "currency": "EUR",
      "hotel_id": "sax-paris-lxr-hotels-resorts",
      "review_count": 360,
      "review_label": "Hotel",
      "review_score": 9.2,
      "price_display": "À partir de € 561 par nuit"
    }
  ],
  "children": [
    {
      "url": "https://www.booking.com/country/fr.fr.html",
      "kind": "country",
      "name": "France",
      "hotels_count": null
    },
    {
      "url": "https://www.booking.com/region/fr/ile-de-france.fr.html",
      "kind": "region",
      "name": "Île-de-France",
      "hotels_count": null
    }
  ],
  "pagination": {
    "next": "https://www.booking.com/city/fr/paris.fr.html?offset=25",
    "page": 1,
    "per_page": 25,
    "total_pages": null,
    "total_results": null
  },
  "country_code": "fr",
  "hotels_count": 13135
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `kind` | string |  |
| `name` | string |  |
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].stars` | integer |  |
| `results[].address` | string |  |
| `results[].currency` | string |  |
| `results[].hotel_id` | string |  |
| `results[].review_count` | integer |  |
| `results[].review_label` | string |  |
| `results[].review_score` | number |  |
| `results[].price_display` | string |  |
| `children[]` | object[] |  |
| `children[].url` | string |  |
| `children[].kind` | string |  |
| `children[].name` | string |  |
| `children[].hotels_count` | null |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |

## Booking Flight Search API

Flight offers for an IATA pair such as PAR-LON, or a Booking flights URL. On an IATA pair, dates are optional. A flights URL is fetched as-is and dates are not applied.

`GET | POST https://api.piloterr.com/v2/booking/flight/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. IATA pair, or a Booking flights URL. The value sent is the code or the page URL, not an API URL. |
| `depart` | string | — | Optional. YYYY-MM-DD. Omit it: the route page still returns fares. If both dates are set, return_date must be after depart. |
| `return_date` | string | — | Optional. YYYY-MM-DD. Omit it for the route fares or a one-way hint. Must be after depart when both are set. |
| `adults` | number | — | Optional. Default 1. |
| `language` | string | — | Optional. Default en-gb. |
| `currency` | string | — | Optional. Default USD. |
| `page` | number | — | Optional. Default 1. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/flight/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "PAR-LON",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingFlightSearch = {
  results?: {
    url?: string;
    price?: number;
    route?: string;
    stops?: string;
    airline?: unknown;
    currency?: string;
    duration?: unknown;
    arrive_at?: unknown;
    depart_at?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "PAR-LON",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/flight/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingFlightSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/flight/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "PAR-LON"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://flights.booking.com/flights/PAR-LON/",
      "price": 83.84,
      "route": "PAR Paris LON London",
      "stops": "Aller-retour Classe économique 1 passager",
      "airline": null,
      "currency": "EUR",
      "duration": null,
      "arrive_at": null,
      "depart_at": "sam. 14 nov. - mer. 18 nov.",
      "price_display": "sam. 14 nov. - mer. 18 nov. € 83,84"
    },
    {
      "url": "https://flights.booking.com/flights/PAR-LON/",
      "price": 84.74,
      "route": "PAR Paris LON London",
      "stops": "Aller-retour Classe économique 1 passager",
      "airline": null,
      "currency": "EUR",
      "duration": null,
      "arrive_at": null,
      "depart_at": "sam. 21 nov. - mer. 25 nov.",
      "price_display": "sam. 21 nov. - mer. 25 nov. € 84,74"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 25,
    "total_pages": 1,
    "total_results": 3
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].price` | number |  |
| `results[].route` | string |  |
| `results[].stops` | string |  |
| `results[].airline` | null |  |
| `results[].currency` | string |  |
| `results[].duration` | null |  |
| `results[].arrive_at` | null |  |
| `results[].depart_at` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Booking Hotel Info API

Property page: description, facilities, coordinates and photos for a Booking hotel URL.

`GET | POST https://api.piloterr.com/v2/booking/hotel/info` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Full https://www.booking.com/hotel/{country}/{slug} URL. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |
| `check_in` | string | — | Optional. Send only together with check_out. |
| `check_out` | string | — | Optional. Required only when check_in is set. |
| `adults` | number | — | Optional. Default 2. |
| `children` | number | — | Optional. Default 0. |
| `children_ages` | string | — | Optional. |
| `rooms` | number | — | Optional. Default 1. |
| `language` | string | — | Optional. Default en-gb. |
| `currency` | string | — | Optional. Default USD. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/hotel/info",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingHotelInfo = {
  url?: string;
  name?: string;
  rooms?: {
    beds?: string;
    name?: string;
    currency?: string;
    occupancy?: string;
  }[];
  images?: string[];
  address?: unknown;
  results?: unknown[];
  check_in?: unknown;
  currency?: string;
  hotel_id?: string;
  latitude?: string;
  check_out?: unknown;
  longitude?: string;
  facilities?: string[];
  description?: string;
  review_count?: unknown;
  review_label?: string;
  review_score?: number;
};

const params = new URLSearchParams({
  "query": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/hotel/info?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingHotelInfo;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/hotel/info
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
  "name": "Hotel Elysée Montmartre",
  "rooms": [
    {
      "beds": "1 lit double",
      "name": "Chambre Classique",
      "currency": "EUR",
      "occupancy": "2 adultes"
    }
  ],
  "images": [
    "https://cf.bstatic.com/xdata/images/hotel/max1024x768/727407309.jpg?k=e4975a801d56b4506ef15a36f03bfcbce355fd7fd7c1cd03295b9fddb54e1863&o=",
    "https://cf.bstatic.com/xdata/images/hotel/max500/631101901.jpg?k=595529e00ec2f2728cebc83bc5eea707742c355d43c846a6b413502cb2c2ab77&o="
  ],
  "address": null,
  "results": [],
  "check_in": null,
  "currency": "EUR",
  "hotel_id": "elysee-montmartre",
  "latitude": "48.8830527",
  "check_out": null,
  "longitude": "2.3435835",
  "facilities": [
    "Parking",
    "Connexion Wi-Fi gratuite"
  ],
  "description": "L’établissement Hotel Elysée Montmartre se situe à Paris, à 1,1 km de ce lieu d’intérêt : Gare du Nord. Il possède un service de concierg…",
  "review_count": null,
  "review_label": "note",
  "review_score": 9.3
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string |  |
| `name` | string |  |
| `rooms[]` | object[] |  |
| `rooms[].beds` | string |  |
| `rooms[].name` | string |  |
| `rooms[].currency` | string |  |
| `rooms[].occupancy` | string |  |
| `images` | string[] |  |
| `address` | null |  |
| `results` | any[] |  |
| `check_in` | null |  |
| `currency` | string |  |
| `hotel_id` | string |  |
| `latitude` | string |  |
| `check_out` | null |  |
| `longitude` | string |  |
| `facilities` | string[] |  |
| `description` | string |  |
| `review_count` | null |  |
| `review_label` | string |  |
| `review_score` | number |  |

## Booking Hotel Reviews API

Guest comments for a Booking hotel URL. Featured reviews on the property page are used when the review list is not rendered.

`GET | POST https://api.piloterr.com/v2/booking/hotel/reviews` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Hotel URL. |
| `language` | string | — | Optional. Default en-gb. |
| `page` | number | — | Optional. Default 1. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/hotel/reviews",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingHotelReviews = {
  results?: {
    date?: unknown;
    room?: unknown;
    score?: unknown;
    title?: unknown;
    negative?: unknown;
    positive?: string;
    response?: unknown;
    country_code?: string;
    traveler_type?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/hotel/reviews?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingHotelReviews;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/hotel/reviews
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "date": null,
      "room": null,
      "score": null,
      "title": null,
      "negative": null,
      "positive": "« La localisation et l'accueil charmant et souriant de Valentina »",
      "response": null,
      "country_code": "France",
      "traveler_type": "Mathilde"
    },
    {
      "date": null,
      "room": null,
      "score": null,
      "title": null,
      "negative": null,
      "positive": "« Le confort ,le deco ,le personnel ,les petites touches d’attention - Superbes! »",
      "response": null,
      "country_code": "France",
      "traveler_type": "Marina"
    }
  ],
  "pagination": {
    "next": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html?offset=10",
    "page": 1,
    "per_page": 10,
    "total_pages": null,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].date` | null |  |
| `results[].room` | null |  |
| `results[].score` | null |  |
| `results[].title` | null |  |
| `results[].negative` | null |  |
| `results[].positive` | string |  |
| `results[].response` | null |  |
| `results[].country_code` | string |  |
| `results[].traveler_type` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Booking Hotel Search API

Search Booking.com stays by city name, or by a city, region, district, landmark, airport or search URL. A hotel page URL belongs on hotel info.

`GET | POST https://api.piloterr.com/v2/booking/hotel/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. City name such as Paris, or a Booking city or search URL. A hotel page URL belongs on hotel info. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |
| `return_page_source` | boolean | — | Optional. Default false. true returns {"result": html} instead of JSON. A Chrome, Brave, or Internet Explorer proxy error is still HTTP 500, and that error page is not returned. |
| `check_in` | string | — | Optional. YYYY-MM-DD. Send it only together with check_out, otherwise the API returns 400. |
| `check_out` | string | — | Optional. YYYY-MM-DD. Required only when check_in is set, and it must be after check_in. |
| `adults` | number | — | Optional. Default 2. |
| `children` | number | — | Optional. Default 0. |
| `children_ages` | string | — | Optional. One age per child. If children is set and this is empty, each child is 8. |
| `rooms` | number | — | Optional. Default 1. |
| `language` | string | — | Optional. Default en-gb. Unknown code returns 400. |
| `currency` | string | — | Optional. Default USD. Must be 3 letters or the API returns 400. |
| `page` | number | — | Optional. Default 1. |
| `min_score` | string | — | Optional. 0 to 10. |
| `stars` | string | — | Optional. 1-5 or any. |
| `property_type` | string | — | Optional. hotels, apartments, hostels, villas, resorts, holiday homes. |
| `sort_by` | string | — | Optional. price, review_score, distance, class. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/hotel/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Paris",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingHotelSearch = {
  results?: {
    url?: string;
    name?: string;
    image?: string;
    price?: number;
    stars?: number;
    address?: string;
    currency?: string;
    hotel_id?: string;
    review_count?: number;
    review_label?: string;
    review_score?: number;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: unknown;
  };
  destination?: {
    label?: string;
    dest_id?: string;
    dest_type?: string;
  };
};

const params = new URLSearchParams({
  "query": "Paris",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/hotel/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingHotelSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/hotel/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Paris"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.booking.com/hotel/fr/elysee-montmartre.fr.html",
      "name": "Hotel Elysée Montmartre",
      "image": "https://cf.bstatic.com/xdata/images/hotel/270x200/727407309.jpg?k=e4975a801d56b4506ef15a36f03bfcbce355fd7fd7c1cd03295b9fddb54e1863&o=",
      "price": 313,
      "stars": 4,
      "address": "Hôtel à Paris (18e arr.)",
      "currency": "EUR",
      "hotel_id": "elysee-montmartre",
      "review_count": 495,
      "review_label": "Fabuleux",
      "review_score": 9.2,
      "price_display": "À partir de € 313 par nuit"
    },
    {
      "url": "https://www.booking.com/hotel/fr/sax-paris-lxr-hotels-resorts.fr.html",
      "name": "Hotel SAX Paris, LXR Hotels & Resorts",
      "image": "https://cf.bstatic.com/xdata/images/hotel/270x200/930596391.jpg?k=59512ef602164732872dcc507134f1e6de8710a11ebdda9f329ba01c28402f34&o=",
      "price": 561,
      "stars": 5,
      "address": "Hôtel à Paris (7e arr.)",
      "currency": "EUR",
      "hotel_id": "sax-paris-lxr-hotels-resorts",
      "review_count": 360,
      "review_label": "Fabuleux",
      "review_score": 9.2,
      "price_display": "À partir de € 561 par nuit"
    }
  ],
  "pagination": {
    "next": "https://www.booking.com/city/fr/paris.fr.html?offset=25",
    "page": 1,
    "per_page": 25,
    "total_pages": null,
    "total_results": null
  },
  "destination": {
    "label": "Paris, Île-de-France, France",
    "dest_id": "-1456928",
    "dest_type": "city"
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].stars` | integer |  |
| `results[].address` | string |  |
| `results[].currency` | string |  |
| `results[].hotel_id` | string |  |
| `results[].review_count` | integer |  |
| `results[].review_label` | string |  |
| `results[].review_score` | number |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |
| `destination` | object |  |
| `destination.label` | string |  |
| `destination.dest_id` | string |  |
| `destination.dest_type` | string |  |

## Booking Location Search API

Autocomplete a place name, or a Booking city URL such as https://www.booking.com/city/fr/paris.fr.html. The URL is read as the place name. return_page_source is not supported and returns 400.

`GET | POST https://api.piloterr.com/v2/booking/location/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Place name or a Booking URL. A city URL is read as the place name. |
| `language` | string | — | Optional. Default en-gb. |
| `country` | string | — | Optional. Two-letter market code. The value sent is the code, for example ar. It does not change the proxy. Booking sets the cookie explicit_language_preference and the Accept-Language header. If language is empty, this … |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/location/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Paris",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type BookingLocationSearch = {
  results?: {
    label?: string;
    title?: string;
    dest_id?: string;
    latitude?: number;
    subtitle?: string;
    dest_type?: string;
    longitude?: number;
    country_code?: string;
    hotels_count?: unknown;
  }[];
};

const params = new URLSearchParams({
  "query": "Paris",
});

const response = await fetch(`https://api.piloterr.com/v2/booking/location/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as BookingLocationSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/booking/location/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "Paris"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "label": "Paris, Île-de-France, France",
      "title": "Paris",
      "dest_id": "-1456928",
      "latitude": 48.8566818237305,
      "subtitle": "Île-de-France, France",
      "dest_type": "city",
      "longitude": 2.35147643089294,
      "country_code": "fr",
      "hotels_count": null
    },
    {
      "label": "Centre de Paris, Paris, Île-de-France, France",
      "title": "Centre de Paris",
      "dest_id": "2281",
      "latitude": 48.8580703735352,
      "subtitle": "Paris, Île-de-France, France",
      "dest_type": "district",
      "longitude": 2.33013200759888,
      "country_code": "fr",
      "hotels_count": null
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].label` | string |  |
| `results[].title` | string |  |
| `results[].dest_id` | string |  |
| `results[].latitude` | number |  |
| `results[].subtitle` | string |  |
| `results[].dest_type` | string |  |
| `results[].longitude` | number |  |
| `results[].country_code` | string |  |
| `results[].hotels_count` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Attraction Info | Attraction Search | Car Search | Countries | Destination | Flight Search | Hotel Info | Hotel Reviews | Hotel Search | Location Search |
|---|---|---|---|---|---|---|---|---|---|---|
| cURL (Bash) | [`attraction-info`](examples/curl/attraction_info.sh) | [`attraction-search`](examples/curl/attraction_search.sh) | [`car-search`](examples/curl/car_search.sh) | [`destination-countries`](examples/curl/destination_countries.sh) | [`destination-info`](examples/curl/destination_info.sh) | [`flight-search`](examples/curl/flight_search.sh) | [`hotel-info`](examples/curl/hotel_info.sh) | [`hotel-reviews`](examples/curl/hotel_reviews.sh) | [`hotel-search`](examples/curl/hotel_search.sh) | [`location-search`](examples/curl/location_search.sh) |
| PHP | [`attraction-info`](examples/php/attraction_info.php) | [`attraction-search`](examples/php/attraction_search.php) | [`car-search`](examples/php/car_search.php) | [`destination-countries`](examples/php/destination_countries.php) | [`destination-info`](examples/php/destination_info.php) | [`flight-search`](examples/php/flight_search.php) | [`hotel-info`](examples/php/hotel_info.php) | [`hotel-reviews`](examples/php/hotel_reviews.php) | [`hotel-search`](examples/php/hotel_search.php) | [`location-search`](examples/php/location_search.php) |
| C# | [`attraction-info`](examples/csharp/AttractionInfo.cs) | [`attraction-search`](examples/csharp/AttractionSearch.cs) | [`car-search`](examples/csharp/CarSearch.cs) | [`destination-countries`](examples/csharp/DestinationCountries.cs) | [`destination-info`](examples/csharp/DestinationInfo.cs) | [`flight-search`](examples/csharp/FlightSearch.cs) | [`hotel-info`](examples/csharp/HotelInfo.cs) | [`hotel-reviews`](examples/csharp/HotelReviews.cs) | [`hotel-search`](examples/csharp/HotelSearch.cs) | [`location-search`](examples/csharp/LocationSearch.cs) |
| Go | [`attraction-info`](examples/go/attraction_info.go) | [`attraction-search`](examples/go/attraction_search.go) | [`car-search`](examples/go/car_search.go) | [`destination-countries`](examples/go/destination_countries.go) | [`destination-info`](examples/go/destination_info.go) | [`flight-search`](examples/go/flight_search.go) | [`hotel-info`](examples/go/hotel_info.go) | [`hotel-reviews`](examples/go/hotel_reviews.go) | [`hotel-search`](examples/go/hotel_search.go) | [`location-search`](examples/go/location_search.go) |
| Java | [`attraction-info`](examples/java/AttractionInfoExample.java) | [`attraction-search`](examples/java/AttractionSearchExample.java) | [`car-search`](examples/java/CarSearchExample.java) | [`destination-countries`](examples/java/DestinationCountriesExample.java) | [`destination-info`](examples/java/DestinationInfoExample.java) | [`flight-search`](examples/java/FlightSearchExample.java) | [`hotel-info`](examples/java/HotelInfoExample.java) | [`hotel-reviews`](examples/java/HotelReviewsExample.java) | [`hotel-search`](examples/java/HotelSearchExample.java) | [`location-search`](examples/java/LocationSearchExample.java) |
| Ruby | [`attraction-info`](examples/ruby/attraction_info.rb) | [`attraction-search`](examples/ruby/attraction_search.rb) | [`car-search`](examples/ruby/car_search.rb) | [`destination-countries`](examples/ruby/destination_countries.rb) | [`destination-info`](examples/ruby/destination_info.rb) | [`flight-search`](examples/ruby/flight_search.rb) | [`hotel-info`](examples/ruby/hotel_info.rb) | [`hotel-reviews`](examples/ruby/hotel_reviews.rb) | [`hotel-search`](examples/ruby/hotel_search.rb) | [`location-search`](examples/ruby/location_search.rb) |
| Node.js | [`attraction-info`](examples/nodejs/attraction_info.mjs) | [`attraction-search`](examples/nodejs/attraction_search.mjs) | [`car-search`](examples/nodejs/car_search.mjs) | [`destination-countries`](examples/nodejs/destination_countries.mjs) | [`destination-info`](examples/nodejs/destination_info.mjs) | [`flight-search`](examples/nodejs/flight_search.mjs) | [`hotel-info`](examples/nodejs/hotel_info.mjs) | [`hotel-reviews`](examples/nodejs/hotel_reviews.mjs) | [`hotel-search`](examples/nodejs/hotel_search.mjs) | [`location-search`](examples/nodejs/location_search.mjs) |

## Practical use cases

- **Price tracking** — Monitor rates and offers over time.
- **Reputation monitoring** — Track ratings and reviews of venues and competitors.
- **Local market research** — Map businesses, venues and events by area.
- **Logistics visibility** — Follow shipments and statuses where available.
- **Travel products** — Power comparison tools and alerts with structured data.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Booking plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Booking?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/booking/attraction/info` **300**, `/v2/booking/attraction/search` **300**, `/v2/booking/car/search` **300**, `/v2/booking/destination/countries` **300**, `/v2/booking/destination/info` **300**, `/v2/booking/flight/search` **300**, `/v2/booking/hotel/info` **300**, `/v2/booking/hotel/reviews` **300**, `/v2/booking/hotel/search` **300**, `/v2/booking/location/search` **300**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Booking API return?

Each endpoint returns structured JSON: **Booking Attraction Info** — `url`, `name`, `image`, `price`, `rating`, `address`; **Booking Attraction Search** — `results[]`, `results[].url`, `results[].city`, `results[].name`, `results[].image`, `results[].price`; **Booking Car Search** — `results[]`, `results[].car`, `results[].url`, `results[].price`, `results[].currency`, `results[].supplier`; **Booking Countries** — `results[]`, `results[].url`, `results[].name`, `results[].country_code`, `results[].hotels_count`, `pagination`.

### How do I paginate Booking results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `country`, `language` — see the parameter tables above for accepted values.

### Can I get the raw HTML instead of JSON?

Yes. Set `return_page_source=true` and the response becomes `{"result": "..."}` with the page source.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [AIDA Cruises Scraper API](https://github.com/piloterr/aida-scraper)
- [Auto Europe Scraper API](https://github.com/piloterr/autoeurope-scraper)
- [Carnival Cruise Line Scraper API](https://github.com/piloterr/carnival-scraper)
- [Celebrity Cruises Scraper API](https://github.com/piloterr/celebritycruises-scraper)
- [Costa Cruises Scraper API](https://github.com/piloterr/costacrociere-scraper)
- [Despegar Scraper API](https://github.com/piloterr/despegar-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Booking is a trademark of its respective owner. This repository is not affiliated with or endorsed by Booking. Examples are released under the MIT license.</sub>
