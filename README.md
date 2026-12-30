<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=booking-scraper"><img src="images/banner.png" alt="Booking Scraper API by Piloterr – scrape Booking data as JSON" width="100%"></a>
</p>

# Booking Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=booking-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Booking Scraper API** lets you extract public data from Booking as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Booking Attraction Info API** — Read one Booking.com attraction page and get the activity's title, description, starting price, guest rating, review count, image and address.
- **Booking Attraction Search API** — Search the things to do Booking.com sells in a city — tours, museums, cruises — and get each activity's name, URL, starting price, rating and image.
- **Booking Car Search API** — Average daily car rental rates from Booking.com for a city or a cars page URL: place label, price, printed price line and the cars page link.
- **Booking Countries API** — List the countries Booking.com covers, with each country name, two-letter code, hub URL and property count, in the language you choose.
- **Booking Destination Info API** — Read a Booking.com destination hub (country, region, city, district, landmark, airport) and get its title, property count, child hubs and hotel cards.
- **Booking Flight Search API** — Flight offers from Booking.com: give two airport codes such as PAR-LON, or a flights page URL, and get prices, dates, stops and the offer link.
- **Booking Hotel Info API** — Read one Booking.com property page as JSON: description, facilities, photos, coordinates, guest score and room rates, for given dates and guests.
- **Booking Hotel Reviews API** — Read the guest reviews of one Booking.com property, ten per page: score, title, positive and negative comments, date and traveller type, from its URL.
- **Booking Hotel Search API** — Search Booking.com stays by place name or page URL and get one page of property cards with price, guest score, stars and address, for given dates and guests.
- **Booking Location Search API** — Turn a place name, or a Booking page URL, into Booking's own destination suggestions: up to five places with id, type, label and coordinates.

Use it for price tracking, review and reputation monitoring, local market research or logistics tracking.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Booking Attraction Info API](#booking-attraction-info-api) | `/v2/booking/attraction/info` | 300 | Read one Booking.com attraction page and get the activity's title, description, starting price, guest rating, review count, image and address. |
| [Booking Attraction Search API](#booking-attraction-search-api) | `/v2/booking/attraction/search` | 300 | Search the things to do Booking.com sells in a city — tours, museums, cruises — and get each activity's name, URL, starting price, rating and image. |
| [Booking Car Search API](#booking-car-search-api) | `/v2/booking/car/search` | 300 | Average daily car rental rates from Booking.com for a city or a cars page URL |
| [Booking Countries API](#booking-countries-api) | `/v2/booking/destination/countries` | 300 | List the countries Booking.com covers, with each country name, two-letter code, hub URL and property count, in the language you choose. |
| [Booking Destination Info API](#booking-destination-info-api) | `/v2/booking/destination/info` | 300 | Read a Booking.com destination hub (country, region, city, district, landmark, airport) and get its title, property count, child hubs and hotel cards. |
| [Booking Flight Search API](#booking-flight-search-api) | `/v2/booking/flight/search` | 300 | Flight offers from Booking.com |
| [Booking Hotel Info API](#booking-hotel-info-api) | `/v2/booking/hotel/info` | 300 | Read one Booking.com property page as JSON |
| [Booking Hotel Reviews API](#booking-hotel-reviews-api) | `/v2/booking/hotel/reviews` | 300 | Read the guest reviews of one Booking.com property, ten per page |
| [Booking Hotel Search API](#booking-hotel-search-api) | `/v2/booking/hotel/search` | 300 | Search Booking.com stays by place name or page URL and get one page of property cards with price, guest score, stars and address, for given dates and guests. |
| [Booking Location Search API](#booking-location-search-api) | `/v2/booking/location/search` | 300 | Turn a place name, or a Booking page URL, into Booking's own destination suggestions |

## Table of contents

- [How it works](#how-it-works)
- [Booking Attraction Info API](#booking-attraction-info-api)
- [Booking Attraction Search API](#booking-attraction-search-api)
- [Booking Car Search API](#booking-car-search-api)
- [Booking Countries API](#booking-countries-api)
- [Booking Destination Info API](#booking-destination-info-api)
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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=booking-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Booking Attraction Info API

Read one Booking.com attraction page and get the activity's title, description, starting price, guest rating, review count, image and address.

`GET | POST https://api.piloterr.com/v2/booking/attraction/info` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Attraction URL under /attractions/, not a search-results URL. |
| `language` | string | — | Optional, default en-gb. The page is fetched exactly at the URL you pass: a page ending in .fr.html comes back in French. This parameter does not change the fetched page. An unknown value returns 400. |
| `currency` | string | — | Optional. Three-letter ISO 4217 code, default USD. It labels the parsed price; it does not change the price Booking renders. Pass the currency the page shows, EUR on the French attraction pages. Any other format returns … |
| `country` | string | — | Optional. Two-letter market code, such as de or ar. Booking receives a language cookie and the Accept-Language header for that market; the fetched URL is not rewritten. It does not change the exit IP. Any other code retu… |
| `return_page_source` | boolean | — | Optional. Default false. true returns the raw HTML of the attraction page as {"result": html} instead of the parsed JSON. |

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
  currency?: string;
  review_count?: number;
  review_label?: string;
  price_display?: string;
  description?: string;
  address?: string;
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
  "currency": "EUR",
  "review_count": 5962,
  "review_label": "Commentaires",
  "price_display": "18 €"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | The attraction URL as fetched. |
| `name` | string | Title of the attraction page (its heading). |
| `image` | string | First real picture on the page; Booking's flag and design assets are skipped. |
| `price` | integer | Starting price as a number, from the printed price or, when the page shows none, from the structured data of the page. |
| `rating` | number | Guest rating of the activity, out of 10. |
| `currency` | string | Currency code of the price: the code you passed, or the one carried by the structured data. |
| `review_count` | integer | Number of guest reviews. |
| `review_label` | string | The word Booking prints next to the rating, such as the French word for reviews. |
| `price_display` | string | The price as printed, or a compact form built from the structured data. |
| `description` | string | Description published on the page, when the page carries one. |
| `address` | string | Address of the activity, when the page shows one. |

## Booking Attraction Search API

Search the things to do Booking.com sells in a city — tours, museums, cruises — and get each activity's name, URL, starting price, rating and image.

`GET | POST https://api.piloterr.com/v2/booking/attraction/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. City name or attractions search URL. |
| `language` | string | — | Optional, default en-gb. With a city name in query it sets the locale of the search page that is fetched. With a full URL the page is fetched exactly at that URL. An unknown value returns 400. |
| `currency` | string | — | Optional. Three-letter ISO 4217 code, default USD. It labels the parsed price; it does not change the prices Booking renders. Pass the currency the page shows, EUR on the French attractions pages, so price and currency m… |
| `page` | number | — | Optional. Page of the card list, 25 cards per page. Default 1. Above 1, the search page is fetched with an offset parameter. |
| `country` | string | — | Optional. Two-letter market code, such as de or ar. Booking receives a language cookie and the Accept-Language header for that market; the fetched URL is not rewritten. It does not change the exit IP. Any other code retu… |
| `return_page_source` | boolean | — | Optional. Default false. true returns the raw HTML of the search page as {"result": html} instead of the parsed JSON. |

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
| `results[]` | object[] | Attraction cards on the requested page: name, url, price and price_display (the starting price printed on the card), currency, rating, review_label, review_coun |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].rating` | number |  |
| `results[].currency` | string |  |
| `results[].review_count` | integer |  |
| `results[].review_label` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | Paging of the card list: page, per_page, total_results and total_pages (always null on this endpoint), and next, the Booking.com URL of the next slice when the  |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Booking Car Search API

Average daily car rental rates from Booking.com for a city or a cars page URL: place label, price, printed price line and the cars page link.

`GET | POST https://api.piloterr.com/v2/booking/car/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. A city name, or the URL of a Booking cars page — a page under /cars/ or on the Booking cars host. With a city name the Booking cars index is read and the rows mentioning that city are kept. An empty value, a UR… |
| `pick_up` | string | — | Optional. Pick-up date, YYYY-MM-DD. Send it only together with drop_off; both are passed to Booking as the rental dates. |
| `drop_off` | string | — | Optional. Drop-off date, YYYY-MM-DD. Required when pick_up is set, and it must be after pick_up. |
| `language` | string | — | Optional, default en-gb. With a city name it sets the locale of the cars index that is fetched. With a full URL the page is fetched exactly at that URL. An unknown value returns 400. |
| `currency` | string | — | Optional. Three-letter ISO 4217 code, default USD. With a city name it is sent to Booking as the selected currency; it also labels the parsed prices. Any other format returns 400. |
| `page` | number | — | Optional. Page of the row list, 25 rows per page. Default 1. |
| `country` | string | — | Optional. Two-letter market code, such as de or ar. Booking receives a language cookie and the Accept-Language header for that market; the fetched URL is not rewritten. It does not change the exit IP. Any other code retu… |
| `return_page_source` | boolean | — | Optional. Default false. true returns the raw HTML of the cars page as {"result": html} instead of the parsed JSON. |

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
      "price_display": "Paris 307 agences de location de voitures Tarif moyen par jour : € 67,41"
    },
    {
      "car": "Aéroport de Paris - Roissy - Charles-de-Gaulle",
      "url": "https://www.booking.com/cars/airport/fr/cdg.fr.html",
      "price": 65.64,
      "currency": "EUR",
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
| `results[]` | object[] | Car rows on the fetched page. From the place rows: car (the place or vehicle label), price (the average daily amount printed), price_display (the full printed l |
| `results[].car` | string |  |
| `results[].url` | string |  |
| `results[].price` | number |  |
| `results[].currency` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | Paging of the row list: page, per_page, total_results, total_pages, and next, the Booking URL of the next slice when more rows exist. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Booking Countries API

List the countries Booking.com covers, with each country name, two-letter code, hub URL and property count, in the language you choose.

`GET | POST https://api.piloterr.com/v2/booking/destination/countries` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `language` | string | — | Optional. Booking locale for the page copy and the country names, default en-gb. An unknown value returns 400. |
| `page` | number | — | Optional. Page of the index to return, 25 countries per page. Default 1. |
| `country` | string | — | Optional. Two-letter market code, such as de or ar. When language is empty, it also sets the page language. It does not change the exit IP. Any other code returns 400. |
| `return_page_source` | boolean | — | Optional. Default false. true returns the raw HTML of the country index as {"result": html} instead of the parsed JSON. |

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
| `results[]` | object[] | Countries on the current page. Each item has name (country name in the requested language), country_code (two-letter code), url (Booking.com hub URL of the coun |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].country_code` | string |  |
| `results[].hotels_count` | integer |  |
| `pagination` | object | Paging block: page (current page number), per_page (25), total_results (countries on the fetched index), total_pages (last page number), next (Booking.com URL o |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Booking Destination Info API

Read a Booking.com destination hub (country, region, city, district, landmark, airport) and get its title, property count, child hubs and hotel cards.

`GET | POST https://api.piloterr.com/v2/booking/destination/info` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. Country, region, city, district, landmark or airport URL. |
| `language` | string | — | Optional, default en-gb. An unknown value returns 400. The hub is fetched exactly at the URL you pass: a page ending in .fr.html comes back in French. This parameter does not change the fetched page. |
| `page` | number | — | Optional. Page of the property cards on the hub, 25 cards per page. Default 1. Above 1, the hub URL is fetched with an offset parameter. |
| `country` | string | — | Optional. Two-letter market code, such as de or ar. Booking receives a language cookie and the Accept-Language header for that market; the hub URL is not rewritten. It does not change the exit IP. Any other code returns … |
| `return_page_source` | boolean | — | Optional. Default false. true returns the raw HTML of the hub page as {"result": html} instead of the parsed JSON. |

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
type BookingDestinationInfo = {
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

const data = (await response.json()) as BookingDestinationInfo;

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
| `url` | string | The hub URL as fetched, without its fragment. |
| `kind` | string | Kind of hub read from the URL path: country, region, city, district, landmark or airport. |
| `name` | string | Title of the hub page (its heading), often a search sentence such as the Paris city heading. |
| `results[]` | object[] | Property cards rendered on the hub: name, url, hotel_id, stars, review_score, review_count, review_label, price, price_display, currency, address, image. |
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
| `children[]` | object[] | Other hubs linked on the page, up to 40: name, kind, url, and hotels_count when the link text carries one. A city links to its region and country, a region to i |
| `children[].url` | string |  |
| `children[].kind` | string |  |
| `children[].name` | string |  |
| `children[].hotels_count` | null |  |
| `pagination` | object | Paging of the property cards: page, per_page, total_results and total_pages (null when the hub heading shows no count), and next, the Booking.com URL of the nex |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |

## Booking Flight Search API

Flight offers from Booking.com: give two airport codes such as PAR-LON, or a flights page URL, and get prices, dates, stops and the offer link.

`GET | POST https://api.piloterr.com/v2/booking/flight/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Required. IATA pair ORIGIN-DESTINATION of two 3-letter codes, or the full URL of a Booking flights page. With a URL the page is fetched as it is and the other parameters are not applied. Any other format, or a URL outsid… |
| `depart` | string | — | Optional. Departure date, YYYY-MM-DD. On an IATA pair, omit it to read the route page and its fares across date ranges. If both dates are set, return_date must be after depart. |
| `return_date` | string | — | Optional. Return date, YYYY-MM-DD. Set it for a round trip, omit it for one way. Must be after depart when both are set. |
| `adults` | number | — | Optional. Number of adults, default 1. Zero, negative or non-integer values return 400. |
| `language` | string | — | Optional, default en-gb. It sets the locale of the route page fetched for an IATA pair. An unknown value returns 400. |
| `currency` | string | — | Optional. Three-letter ISO 4217 code, default USD. It labels the parsed prices and is sent as the selected currency on the dated search page. Pass the currency the page renders, EUR on the French route pages. Any other f… |
| `page` | number | — | Optional. Page of the fare list, 25 cards per page. Default 1. |
| `country` | string | — | Optional. Two-letter market code, such as de or ar. Booking receives a language cookie and the Accept-Language header for that market; the fetched URL is not rewritten. It does not change the exit IP. Any other code retu… |
| `return_page_source` | boolean | — | Optional. Default false. true returns the raw HTML of the flights page as {"result": html} instead of the parsed JSON. |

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
  results?: Record<string, unknown>[];
  pagination?: Record<string, unknown>;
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

Response shape with placeholder values — field names follow the API reference.

```json
{
  "results": [
    {}
  ],
  "pagination": {}
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results` | object[] | Fare cards on the fetched page. From the route fare page: price, price_display, currency, depart_at (the printed date range), stops, url, route; a field the car |
| `pagination` | object | Paging of the fare list: page, per_page, total_results, total_pages, and next, the Booking URL of the next slice when more cards exist. |

## Booking Hotel Info API

Read one Booking.com property page as JSON: description, facilities, photos, coordinates, guest score and room rates, for given dates and guests.

`GET | POST https://api.piloterr.com/v2/booking/hotel/info` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a property page on booking.com whose path contains /hotel/. A plain name, another domain, or a search-results, city or review-list URL returns 400. The url values returned by hotel search fit as they are. |
| `country` | string | — | Two-letter market code that sets the page language when language is empty: the description and the room names then come in that market's language, even for a URL ending in .fr.html — pl gives Polish, ar gives Argentine S… |
| `return_page_source` | boolean | — | Default false. With true the answer is the raw HTML of the page in a result field, instead of the parsed JSON. |
| `check_in` | string | — | Check-in day, in the format YYYY-MM-DD, sent together with check_out or not at all, otherwise the call returns 400. The dates decide which room prices the page shows. |
| `check_out` | string | — | Check-out day, the day you leave the property rather than the last night, in the format YYYY-MM-DD, strictly after check_in. |
| `adults` | number | — | Number of adults, 1 or more. Default 2. |
| `children` | number | — | Number of children, 0 or more. Default 0. |
| `children_ages` | string | — | Ages of the children, comma-separated, one per child, each from 0 to 17; the count must match children. Empty while children is set sends every child as age 8. |
| `rooms` | number | — | Number of rooms, 1 or more. Default 1. |
| `language` | string | — | Language of the page, a Booking locale such as en-gb, en-us, fr, de, es, it, pt-pt, nl or ja; the aliases en, uk, gb, pt, zh and br are accepted. Default: the locale of the URL, so a page ending in .fr.html reads in Fren… |
| `currency` | string | — | Three-letter ISO 4217 code the prices are shown in; room prices come back as numbers in that currency. Default USD; any other shape returns 400. |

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
  currency?: string;
  hotel_id?: string;
  latitude?: string;
  longitude?: string;
  facilities?: string[];
  description?: string;
  review_label?: string;
  review_score?: number;
  address?: string;
  review_count?: number;
  check_in?: string;
  check_out?: string;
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
  "currency": "EUR",
  "hotel_id": "elysee-montmartre",
  "latitude": "48.8830527",
  "longitude": "2.3435835",
  "facilities": [
    "Parking",
    "Connexion Wi-Fi gratuite"
  ],
  "description": "L’établissement Hotel Elysée Montmartre se situe à Paris, à 1,1 km de ce lieu d’intérêt : Gare du Nord. Il possède un service de concierg…",
  "review_label": "note",
  "review_score": 9.3
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the property page, without tracking parameters. |
| `name` | string | Name of the property, from the page header. |
| `rooms[]` | object[] | Room offers read from the rate table: name with, when printed, beds, occupancy, price, price_display and currency. |
| `rooms[].beds` | string |  |
| `rooms[].name` | string |  |
| `rooms[].currency` | string |  |
| `rooms[].occupancy` | string |  |
| `images` | string[] | Photo URLs of the property, at most eight. |
| `currency` | string | The currency code you asked for. |
| `hotel_id` | string | Slug of the property in its URL, such as elysee-montmartre. |
| `latitude` | string | Latitude of the property, taken from the map link. |
| `longitude` | string | Longitude of the property, taken from the map link. |
| `facilities` | string[] | Amenities and services listed on the page. |
| `description` | string | Written description of the property. |
| `review_label` | string | Word printed next to the score, such as Fabuleux or Wonderful. |
| `review_score` | number | Guest score of the property on a scale of 10, when the page shows one. |
| `address` | string | Address line printed under the property name, when the page shows one. |
| `review_count` | number | Number of guest reviews, when the page shows it. |
| `check_in` | string | Check-in time printed on the page, such as from 15:00. |
| `check_out` | string | Check-out time printed on the page, such as until 12:00. |

## Booking Hotel Reviews API

Read the guest reviews of one Booking.com property, ten per page: score, title, positive and negative comments, date and traveller type, from its URL.

`GET | POST https://api.piloterr.com/v2/booking/hotel/reviews` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of a Booking property page (its path contains /hotel/) or of a Booking review list (reviewlist in its path). A plain name, another domain or any other page returns 400. When the review list renders nothing, the featu… |
| `language` | string | — | Language of the reviews, a Booking locale such as en-gb, en-us, fr, de, es, it, pt-pt, nl or ja; the aliases en, uk, gb, pt, zh and br are accepted. Default: the locale of the URL in query, else en-gb. An unknown value r… |
| `page` | number | — | Review page to read, 10 reviews per page. Default 1. |
| `country` | string | — | Two-letter market code that sets the language of the review list when language is empty, for example ar for Spanish (Argentina) or pl for Polish. It does not rewrite a URL in query. Accepted codes: ar, at, be, br, ca, ch… |
| `return_page_source` | boolean | — | Default false. With true the answer is the raw HTML of the review list page in a result field, instead of the parsed JSON. |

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
    positive?: string;
    country_code?: string;
    traveler_type?: string;
  }[];
  pagination?: {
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
      "positive": "« La localisation et l'accueil charmant et souriant de Valentina »",
      "country_code": "France",
      "traveler_type": "Mathilde"
    },
    {
      "positive": "« Le confort ,le deco ,le personnel ,les petites touches d’attention - Superbes! »",
      "country_code": "France",
      "traveler_type": "Marina"
    }
  ],
  "pagination": {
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
| `results[]` | object[] | Guest reviews on this page. From the review list: score, title, positive and negative comments, date, traveler_type, country_code, room and the property's respo |
| `results[].positive` | string |  |
| `results[].country_code` | string |  |
| `results[].traveler_type` | string |  |
| `pagination` | object | page, per_page (10), next — the URL of the next page when this one returned 10 reviews — and total_results and total_pages, which stay null on this endpoint. |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | null |  |

## Booking Hotel Search API

Search Booking.com stays by place name or page URL and get one page of property cards with price, guest score, stars and address, for given dates and guests.

`GET | POST https://api.piloterr.com/v2/booking/hotel/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Place to search, or the URL of a Booking search-results, city, region, district, landmark or airport page, read as it is. A plain name is resolved through Booking's place autocomplete. A hotel page URL, an attractions UR… |
| `country` | string | — | Two-letter market code that sets the page language when language is empty, for example ar for Spanish (Argentina) or pl for Polish. An explicit language wins, and a pasted URL keeps its own locale. It does not change the… |
| `return_page_source` | boolean | — | Default false. With true the answer is the raw HTML of the page in a result field, instead of the parsed JSON. |
| `check_in` | string | — | Check-in day, in the format YYYY-MM-DD. Send it together with check_out or not at all, otherwise the call returns 400. |
| `check_out` | string | — | Check-out day, the day you leave the property rather than the last night, in the format YYYY-MM-DD, strictly after check_in. |
| `adults` | number | — | Number of adults in the party, 1 or more. Default 2. |
| `children` | number | — | Number of children in the party, 0 or more. Default 0. |
| `children_ages` | string | — | Ages of the children, comma-separated, one per child, each from 0 to 17; the count must match children. Empty while children is set sends every child as age 8. |
| `rooms` | number | — | Number of rooms, 1 or more. Default 1. |
| `language` | string | — | Language of the Booking page, a locale such as en-gb, en-us, fr, de, es, it, pt-pt, pt-br, nl or ja; the aliases en, uk, gb, pt, zh and br are accepted. Default en-gb; an unknown value returns 400. |
| `currency` | string | — | Three-letter ISO 4217 code the prices are shown in; price comes back as a number in that currency. Default USD; any other shape returns 400. |
| `page` | number | — | Result page to read, 25 cards per page. Default 1. |
| `min_score` | string | — | Minimum guest score, from 0 to 10, with a dot or a comma as decimal separator. It becomes Booking's review_score filter, so 8 turns into 80. Out of range or not a number returns 400. |
| `stars` | string | — | Star class of the properties: 1, 2, 3, 4 or 5, or any to read every class. Anything else returns 400. |
| `property_type` | string | — | Type of accommodation: hotels, apartments, hostels, guest houses, homestays, bed and breakfasts, holiday homes, villas, motels, resorts, campsites or luxury tents. Any other value returns 400. |
| `sort_by` | string | — | Order of the results: price, review_score, bayesian_review_score, distance, class, class_asc, class_and_price or review_score_and_price. Any other value returns 400. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/hotel/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Lisbon",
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
  };
  destination?: {
    label?: string;
    dest_id?: string;
    dest_type?: string;
  };
};

const params = new URLSearchParams({
  "query": "Lisbon",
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

{"query": "Lisbon"}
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
    "per_page": 25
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
| `results[]` | object[] | Property cards on this page: name, url, hotel_id, stars, review_score with review_label and review_count, price with price_display and currency, address, distri |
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
| `pagination` | object | page, per_page (25) and next, the Booking URL of the next page; total_results and total_pages appear only when Booking prints a property count. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `destination` | object | The place the query resolved to: dest_id, dest_type and label; empty when the source URL carries no place. |
| `destination.label` | string |  |
| `destination.dest_id` | string |  |
| `destination.dest_type` | string |  |

## Booking Location Search API

Turn a place name, or a Booking page URL, into Booking's own destination suggestions: up to five places with id, type, label and coordinates.

`GET | POST https://api.piloterr.com/v2/booking/location/search` · **300 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Place to resolve: free text such as a city, an airport or a landmark, or a Booking URL. From a URL, the ss value of its query or the last segment of its path is read as the place name. Empty text, or a URL on a domain ot… |
| `language` | string | — | Language of the suggestions, a Booking locale such as en-gb, en-us, fr, de, es, it, pt-pt, nl or ja; the aliases en, uk, gb, pt, zh and br are accepted. The labels come back in that language. Default en-gb; an unknown va… |
| `country` | string | — | Two-letter market code that sets the language of the suggestions when language is empty, for example ar for Spanish (Argentina) or pl for Polish. Accepted codes: ar, at, be, br, ca, ch, cl, cn, co, cz, de, dk, es, fi, fr… |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/booking/location/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Marseille",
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
  }[];
};

const params = new URLSearchParams({
  "query": "Marseille",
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

{"query": "Marseille"}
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
      "country_code": "fr"
    },
    {
      "label": "Centre de Paris, Paris, Île-de-France, France",
      "title": "Centre de Paris",
      "dest_id": "2281",
      "latitude": 48.8580703735352,
      "subtitle": "Paris, Île-de-France, France",
      "dest_type": "district",
      "longitude": 2.33013200759888,
      "country_code": "fr"
    }
  ]
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Place suggestions from Booking's search box, at most five: dest_id, dest_type (city, district, airport, landmark, region or country), label, title, subtitle, co |
| `results[].label` | string |  |
| `results[].title` | string |  |
| `results[].dest_id` | string |  |
| `results[].latitude` | number |  |
| `results[].subtitle` | string |  |
| `results[].dest_type` | string |  |
| `results[].longitude` | number |  |
| `results[].country_code` | string |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Attraction Info | Attraction Search | Car Search | Countries | Destination Info | Flight Search | Hotel Info | Hotel Reviews | Hotel Search | Location Search |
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
- **One API key, hundreds of sources** — Booking plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=booking-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Booking?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/booking/attraction/info` **300**, `/v2/booking/attraction/search` **300**, `/v2/booking/car/search` **300**, `/v2/booking/destination/countries` **300**, `/v2/booking/destination/info` **300**, `/v2/booking/flight/search` **300**, `/v2/booking/hotel/info` **300**, `/v2/booking/hotel/reviews` **300**, `/v2/booking/hotel/search` **300**, `/v2/booking/location/search` **300**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=booking-scraper) for plans.

### What data does the Booking API return?

Each endpoint returns structured JSON: **Booking Attraction Info** — `url`, `name`, `image`, `price`, `rating`, `currency`; **Booking Attraction Search** — `results[]`, `results[].url`, `results[].name`, `results[].image`, `results[].price`, `results[].rating`; **Booking Car Search** — `results[]`, `results[].car`, `results[].url`, `results[].price`, `results[].currency`, `results[].price_display`; **Booking Countries** — `results[]`, `results[].url`, `results[].name`, `results[].country_code`, `results[].hotels_count`, `pagination`.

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
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=booking-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=booking-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=booking-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=booking-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Booking is a trademark of its respective owner. This repository is not affiliated with or endorsed by Booking. Examples are released under the MIT license.</sub>
