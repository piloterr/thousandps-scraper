<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=thousandps-scraper"><img src="images/banner.png" alt="1000PS Scraper API by Piloterr – scrape 1000PS data as JSON" width="100%"></a>
</p>

# 1000PS Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=thousandps-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr 1000PS Scraper API** lets you extract public data from 1000PS as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **1000PS Ad API** — Read one used motorcycle ad on 1000PS in Germany: price, brand, model, year, mileage, seller, description and photos.
- **1000PS Search API** — Search motorcycles for sale on 1000PS Germany by keyword or search URL: price, year, mileage, engine, dealer place and paging.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [1000PS Ad API](#1000ps-ad-api) | `/v2/thousandps/ad` | 200 | Read one used motorcycle ad on 1000PS in Germany |
| [1000PS Search API](#1000ps-search-api) | `/v2/thousandps/search` | 200 | Search motorcycles for sale on 1000PS Germany by keyword or search URL |

## Table of contents

- [How it works](#how-it-works)
- [1000PS Ad API](#1000ps-ad-api)
- [1000PS Search API](#1000ps-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=thousandps-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## 1000PS Ad API

Read one used motorcycle ad on 1000PS in Germany: price, brand, model, year, mileage, seller, description and photos.

`GET | POST https://api.piloterr.com/v2/thousandps/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Address of a used motorcycle ad on 1000ps.de. A keyword, a search page or another domain is refused. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/thousandps/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.1000ps.de/gebrauchtes-motorrad-3661036-kawasaki-meguro-s1",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type R1000PsAd = {
  id?: string;
  url?: string;
  fuel?: string;
  name?: string;
  year?: number;
  brand?: string;
  color?: string;
  drive?: string;
  image?: string;
  model?: string;
  price?: number;
  images?: string[];
  currency?: string;
  location?: string;
  condition?: string;
  mileage_km?: number;
  description?: string;
  seller_name?: string;
  transmission?: string;
  power_display?: string;
  price_display?: string;
  displacement_cc?: number;
};

const params = new URLSearchParams({
  "query": "https://www.1000ps.de/gebrauchtes-motorrad-3661036-kawasaki-meguro-s1",
});

const response = await fetch(`https://api.piloterr.com/v2/thousandps/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as R1000PsAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/thousandps/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.1000ps.de/gebrauchtes-motorrad-3661036-kawasaki-meguro-s1"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "3661036",
  "url": "https://www.1000ps.de/gebrauchtes-motorrad-3661036-kawasaki-meguro-s1",
  "fuel": "Benzin",
  "name": "Kawasaki Meguro S1",
  "year": 2025,
  "brand": "Kawasaki",
  "color": "schwarz",
  "drive": "Kette",
  "image": "https://images5.1000ps.net/g-000366-g_W3661036-kawasaki-meguro-s1-639331969112161390.jpg",
  "model": "Meguro S1",
  "price": 4499,
  "images": [
    "https://images5.1000ps.net/g-000366-g_W3661036-kawasaki-meguro-s1-639331969112161390.jpg",
    "https://images5.1000ps.net/g-000366-g_W3661036_2-kawasaki-meguro-s1-639331969124251330.jpg"
  ],
  "currency": "EUR",
  "location": "Geniner Str. 195, 23560 Lübeck",
  "condition": "Gebrauchtfahrzeug",
  "mileage_km": 191,
  "description": "Ein luftgekühltes Retro-Klassikermodell, das für Tradition und Vertrauen steht.",
  "seller_name": "example",
  "transmission": "Schaltgetriebe",
  "power_display": "13 kW / 18 PS",
  "price_display": "4.499 EUR",
  "displacement_cc": 233
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | 1000PS ad number |
| `url` | string | Address of the ad page |
| `fuel` | string | Fuel type, in German |
| `name` | string | Title of the motorcycle |
| `year` | integer | Year shown on the ad |
| `brand` | string | Manufacturer |
| `color` | string | Colour, in German |
| `drive` | string | Final drive, such as chain or belt, in German |
| `image` | string | Address of the main photo |
| `model` | string | Model name |
| `price` | integer | Asking price |
| `images` | string[] | Addresses of the ad photos |
| `currency` | string | Currency code of the price |
| `location` | string | Seller address |
| `condition` | string | Vehicle category or condition, in German |
| `mileage_km` | integer | Mileage in kilometres |
| `description` | string | Text of the ad |
| `seller_name` | string | Name of the seller |
| `transmission` | string | Gearbox type, in German |
| `power_display` | string | Engine power as written on the ad |
| `price_display` | string | Price as text |
| `displacement_cc` | integer | Engine displacement in cubic centimetres |

## 1000PS Search API

Search motorcycles for sale on 1000PS Germany by keyword or search URL: price, year, mileage, engine, dealer place and paging.

`GET | POST https://api.piloterr.com/v2/thousandps/search` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a search URL on www.1000ps.de/gebrauchte-motorraeder. A URL is used as given, including Seite. pagination.page follows Seite, or 1 when it is absent. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/thousandps/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "kawasaki",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type R1000PsSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    year?: number;
    drive?: string;
    image?: string;
    price?: number;
    currency?: string;
    location?: string;
    condition?: string;
    mileage_km?: number;
    power_display?: string;
    price_display?: string;
    displacement_cc?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "kawasaki",
});

const response = await fetch(`https://api.piloterr.com/v2/thousandps/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as R1000PsSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/thousandps/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "kawasaki"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "3661036",
      "url": "https://www.1000ps.de/gebrauchtes-motorrad-3661036-kawasaki-meguro-s1",
      "name": "Kawasaki Meguro S1",
      "year": 2025,
      "drive": "Kette",
      "image": "https://images5.1000ps.net/g-000366-g_W3661036-kawasaki-meguro-s1-639331969112161390.jpg?height=285&width=420&mode=crop",
      "price": 4499,
      "currency": "EUR",
      "location": "Concessionnaire, 23560 Lübeck (Schleswig-Holstein)",
      "condition": "Occasion",
      "mileage_km": 191,
      "power_display": "13 kW / 18 PS",
      "price_display": "EUR 4.499,-",
      "displacement_cc": 233
    }
  ],
  "pagination": {
    "next": "https://www.1000ps.de/gebrauchte-motorraeder?Seite=2",
    "page": 1,
    "per_page": 24,
    "total_pages": 987,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, name, url, price, price_display, currency, year, mileage_km, displacement_cc, power_display, condition, drive, location, image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].year` | integer |  |
| `results[].drive` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].condition` | string |  |
| `results[].mileage_km` | integer |  |
| `results[].power_display` | string |  |
| `results[].price_display` | string |  |
| `results[].displacement_cc` | integer |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the following page). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — 1000PS plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=thousandps-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape 1000PS?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/thousandps/ad` **200**, `/v2/thousandps/search` **200**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=thousandps-scraper) for plans.

### What data does the 1000PS API return?

Each endpoint returns structured JSON: **1000PS Ad** — `id`, `url`, `fuel`, `name`, `year`, `brand`; **1000PS Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].year`, `results[].drive`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=thousandps-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=thousandps-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=thousandps-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=thousandps-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>1000PS is a trademark of its respective owner. This repository is not affiliated with or endorsed by 1000PS. Examples are released under the MIT license.</sub>
