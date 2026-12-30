<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=coolblue-scraper"><img src="images/banner.png" alt="Coolblue Scraper API by Piloterr – scrape Coolblue data as JSON" width="100%"></a>
</p>

# Coolblue Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=coolblue-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Coolblue Scraper API** lets you extract public data from Coolblue as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Coolblue Product API** — Read one Coolblue product by article number or URL: price, stock, rating, images, pros and cons, specifications and box contents.
- **Coolblue Search API** — Search Coolblue in Belgium, the Netherlands or Germany and get product cards with price, stock, rating, highlights and images.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Coolblue Product API](#coolblue-product-api) | `/v2/coolblue/product` | 100 | Read one Coolblue product by article number or URL |
| [Coolblue Search API](#coolblue-search-api) | `/v2/coolblue/search` | 100 | Search Coolblue in Belgium, the Netherlands or Germany and get product cards with price, stock, rating, highlights and images. |

## Table of contents

- [How it works](#how-it-works)
- [Coolblue Product API](#coolblue-product-api)
- [Coolblue Search API](#coolblue-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=coolblue-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Coolblue Product API

Read one Coolblue product by article number or URL: price, stock, rating, images, pros and cons, specifications and box contents.

`GET | POST https://api.piloterr.com/v2/coolblue/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Coolblue product URL or article number. A search URL is rejected. |
| `region` | string | — | Shop used for a bare article number. A full product URL picks the shop itself. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/coolblue/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.coolblue.nl/product/954607/philips-airfryer-xl-3000-serie-na332-00.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CoolblueProduct = {
  sku?: string;
  url?: string;
  cons?: {
    text?: string;
    title?: string;
  }[];
  name?: string;
  pros?: {
    text?: string;
    title?: string;
  }[];
  brand?: string;
  price?: number;
  images?: string[];
  rating?: number;
  region?: string;
  currency?: string;
  language?: string;
  condition?: string;
  image_url?: string;
  in_the_box?: string[];
  product_id?: string;
  breadcrumbs?: string[];
  description?: string;
  availability?: string;
  review_count?: number;
  included_note?: unknown;
  price_display?: string;
  specifications?: {
    name?: string;
    group?: string;
    value?: string;
  }[];
  manufacturer_code?: string;
  availability_label?: string;
};

const params = new URLSearchParams({
  "query": "https://www.coolblue.nl/product/954607/philips-airfryer-xl-3000-serie-na332-00.html",
});

const response = await fetch(`https://api.piloterr.com/v2/coolblue/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CoolblueProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/coolblue/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.coolblue.nl/product/954607/philips-airfryer-xl-3000-serie-na332-00.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "sku": "954607",
  "url": "https://www.coolblue.nl/product/954607/philips-airfryer-xl-3000-serie-na332-00.html",
  "cons": [
    {
      "text": "zonder stoomfunctie bereid je ingrediënten alleen met hete lucht, dus stoom je niets in deze airfryer.",
      "title": "Geen stoomfunctie"
    }
  ],
  "name": "Philips Airfryer XL 3000 Serie NA332/00",
  "pros": [
    {
      "text": "dankzij de krachtige en snellere luchtverdeling van RapidAir Plus garen je gerechten beter en sneller.",
      "title": "Sneller krokant"
    },
    {
      "text": "door de grote inhoud maak je frietjes voor 3 tot 4 personen.",
      "title": "Voor 3 tot 4 personen"
    }
  ],
  "brand": "Philips",
  "price": 131,
  "images": [
    "https://image.coolblue.nl/500x500/products/2110016",
    "https://image.coolblue.nl/480x360/products/2110016"
  ],
  "rating": 8.9,
  "region": "nl",
  "currency": "EUR",
  "language": "nl",
  "condition": "new",
  "image_url": "https://image.coolblue.nl/500x500/products/2110016",
  "in_the_box": [
    "Handleiding ( 8.26 MB)",
    "Grillrooster"
  ],
  "product_id": "954607",
  "breadcrumbs": [
    "Kleine keukenapparatuur",
    "Friteuses"
  ],
  "description": "Bak krokante gerechten met de Philips Airfryer XL 3000 Serie NA332/00. Deze friteuse bakt alleen met hete lucht en heeft geen stoomfuncti…",
  "availability": "in_stock",
  "review_count": 87,
  "included_note": null,
  "price_display": "131,00 €",
  "specifications": [
    {
      "name": "Artikelnummer",
      "group": "Product",
      "value": "954607"
    },
    {
      "name": "Fabrikantcode",
      "group": "Product",
      "value": "NA332/00"
    }
  ],
  "manufacturer_code": "NA332/00",
  "availability_label": "Op voorraad"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `sku` | string | Article number from the specification table, else product_id. |
| `url` | string | Product page URL. |
| `cons[]` | object[] | Drawbacks listed by Coolblue: title (may be null) and text. |
| `cons[].text` | string |  |
| `cons[].title` | string |  |
| `name` | string | Product name. |
| `pros[]` | object[] | Strengths listed by Coolblue: title (may be null) and text. |
| `pros[].text` | string |  |
| `pros[].title` | string |  |
| `brand` | string | Brand. |
| `price` | integer | Price as a number. |
| `images` | string[] | Image URLs found on the page. |
| `rating` | number | Review score printed on the product page. |
| `region` | string | Shop country: be, nl or de. |
| `currency` | string | Currency code of the price. |
| `language` | string | Page language. |
| `condition` | string | Condition of the offer, such as new. |
| `image_url` | string | First image URL. |
| `in_the_box` | string[] | Items delivered with the product. |
| `product_id` | string | Coolblue article number. |
| `breadcrumbs` | string[] | Category path. |
| `description` | string | Product description text. |
| `availability` | string | Stock status, such as in_stock or sold_out. |
| `review_count` | integer | Number of reviews. |
| `included_note` | null | Note about what is not supplied, such as a missing charger. |

## Coolblue Search API

Search Coolblue in Belgium, the Netherlands or Germany and get product cards with price, stock, rating, highlights and images.

`GET | POST https://api.piloterr.com/v2/coolblue/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Search words, or a Coolblue listing link. A product link is rejected. |
| `page` | number | — | Page number, from 1. |
| `region` | string | — | Shop to search when query is words: be (Belgium, Dutch, default), nl (Netherlands), de (Germany), be-fr (Belgium, French). be-en, nl-en and de-en open the English pages. With a full link, the address picks the shop. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/coolblue/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "sony wh-1000xm5",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type CoolblueSearch = {
  results?: {
    sku?: string;
    url?: string;
    name?: string;
    price?: number;
    images?: string[];
    rating?: number;
    region?: string;
    currency?: string;
    language?: string;
    image_url?: string;
    highlights?: string[];
    product_id?: string;
    availability?: string;
    pickup_label?: string;
    review_count?: number;
    included_note?: string;
    price_display?: string;
    second_chance_url?: string;
    second_chance_label?: string;
    second_chance_price?: number;
    second_chance_price_display?: string;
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
  "query": "sony wh-1000xm5",
});

const response = await fetch(`https://api.piloterr.com/v2/coolblue/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as CoolblueSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/coolblue/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "sony wh-1000xm5"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "sku": "905648",
      "url": "https://www.coolblue.be/nl/product/905648/sony-wh-1000xm5-zwart.html",
      "name": "Sony WH-1000XM5 Zwart",
      "price": 259,
      "images": [
        "https://image.coolblue.be/transparent/max/320xauto/products/1755757",
        "https://image.coolblue.be/500x500/products/1755757"
      ],
      "rating": 8.7,
      "region": "be",
      "currency": "EUR",
      "language": "nl",
      "image_url": "https://image.coolblue.be/transparent/max/320xauto/products/1755757",
      "highlights": [
        "Over ear",
        "30 uur batterijduur"
      ],
      "product_id": "905648",
      "availability": "in_stock",
      "pickup_label": "Nog sneller op te halen in 11 Coolblue-winkels",
      "review_count": 406,
      "included_note": "Geen oplader meegeleverd",
      "price_display": "259,00 €",
      "second_chance_url": "https://www.coolblue.be/nl/product-tweedekans/905648",
      "second_chance_label": "Voordelige Tweedekans van Sony WH-1000XM5 Zwart",
      "second_chance_price": 228,
      "second_chance_price_display": "228,00 €"
    },
    {
      "sku": "924585",
      "url": "https://www.coolblue.be/nl/product/924585/sony-wh-1000xm5-blauw.html",
      "name": "Sony WH-1000XM5 Blauw",
      "price": 259,
      "images": [
        "https://image.coolblue.be/transparent/max/320xauto/products/1904275",
        "https://image.coolblue.be/500x500/products/1904275"
      ],
      "rating": 8.7,
      "region": "be",
      "currency": "EUR",
      "language": "nl",
      "image_url": "https://image.coolblue.be/transparent/max/320xauto/products/1904275",
      "highlights": [
        "Over ear",
        "30 uur batterijduur"
      ],
      "product_id": "924585",
      "availability": "in_stock",
      "pickup_label": "Nog sneller op te halen in 6 Coolblue-winkels",
      "review_count": 406,
      "included_note": "Geen oplader meegeleverd",
      "price_display": "259,00 €"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 1,
    "total_results": 20
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Product cards: product_id, sku, name, url, image_url, images, price, price_display, currency, availability, rating (out of 10), review_count, highlights, region |
| `results[].sku` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].price` | integer |  |
| `results[].images` | string[] |  |
| `results[].rating` | number |  |
| `results[].region` | string |  |
| `results[].currency` | string |  |
| `results[].language` | string |  |
| `results[].image_url` | string |  |
| `results[].highlights` | string[] |  |
| `results[].product_id` | string |  |
| `results[].availability` | string |  |
| `results[].pickup_label` | string |  |
| `results[].review_count` | integer |  |
| `results[].included_note` | string |  |
| `results[].price_display` | string |  |
| `results[].second_chance_url` | string |  |
| `results[].second_chance_label` | string |  |
| `results[].second_chance_price` | integer |  |
| `results[].second_chance_price_display` | string |  |
| `pagination` | object | page, per_page (products returned), total_results, total_pages and next (URL of the following page or null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Price monitoring** — Track prices, promotions and availability over time to react to competitors.
- **Assortment & catalog tracking** — Follow new products, delisted items and category changes.
- **Competitor analysis** — Benchmark ranges, brands and positioning across retailers.
- **Product research** — Spot best-sellers and trends from search results.
- **Catalog enrichment** — Pull titles, images and attributes into your PIM or marketplace listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Coolblue plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=coolblue-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Coolblue?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/coolblue/product` **100**, `/v2/coolblue/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=coolblue-scraper) for plans.

### What data does the Coolblue API return?

Each endpoint returns structured JSON: **Coolblue Product** — `sku`, `url`, `cons[]`, `cons[].text`, `cons[].title`, `name`; **Coolblue Search** — `results[]`, `results[].sku`, `results[].url`, `results[].name`, `results[].price`, `results[].images`.

### How do I paginate Coolblue results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Can I target a specific country or language?

Yes, use `region` — see the parameter tables above for accepted values.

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

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=coolblue-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=coolblue-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=coolblue-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=coolblue-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Coolblue is a trademark of its respective owner. This repository is not affiliated with or endorsed by Coolblue. Examples are released under the MIT license.</sub>
