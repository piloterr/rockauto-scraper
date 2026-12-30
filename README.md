<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=rockauto-scraper"><img src="images/banner.png" alt="RockAuto Scraper API by Piloterr – scrape RockAuto data as JSON" width="100%"></a>
</p>

# RockAuto Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=rockauto-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr RockAuto Scraper API** lets you extract public data from RockAuto as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **RockAuto Product API** — Get the brand, part number, price, image, description and specifications of one car part from its RockAuto more-info page URL.
- **RockAuto Search API** — Search RockAuto by part number and get the matching car parts with brand, category, price, image and URL, to compare brands.

Use it for price monitoring, assortment tracking, competitor analysis, product research or catalog enrichment.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [RockAuto Product API](#rockauto-product-api) | `/v2/rockauto/product` | 100 | Get the brand, part number, price, image, description and specifications of one car part from its RockAuto more-info page URL. |
| [RockAuto Search API](#rockauto-search-api) | `/v2/rockauto/search` | 100 | Search RockAuto by part number and get the matching car parts with brand, category, price, image and URL, to compare brands. |

## Table of contents

- [How it works](#how-it-works)
- [RockAuto Product API](#rockauto-product-api)
- [RockAuto Search API](#rockauto-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=rockauto-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## RockAuto Product API

Get the brand, part number, price, image, description and specifications of one car part from its RockAuto more-info page URL.

`GET | POST https://api.piloterr.com/v2/rockauto/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | RockAuto moreinfo.php URL of one part, with its pk value. |
| `return_page_source` | boolean | — | When true, return the fetched HTML instead of JSON. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/rockauto/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.rockauto.com/en/moreinfo.php?pk=360657&cc=0&pt=5340",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RockautoProduct = {
  url?: string;
  brand?: string;
  price?: number;
  title?: string;
  currency?: string;
  image_url?: string;
  product_id?: string;
  description?: string;
  part_number?: string;
  price_display?: string;
  specifications?: {
    Class?: string;
    Style?: string;
    Height?: string;
    Micron?: string;
    "Duty Type"?: string;
    "Flow Rate"?: string;
    "Beta Ratio"?: string;
    "Thread Size"?: string;
    "Burst Pressure"?: string;
    "Media Material"?: string;
    "Inner Diameter Top"?: string;
    "Outer Diameter Top"?: string;
    "Anti-Drain Back Valve"?: string;
    "Bypass Relief Valve Setting"?: string;
  };
};

const params = new URLSearchParams({
  "query": "https://www.rockauto.com/en/moreinfo.php?pk=360657&cc=0&pt=5340",
});

const response = await fetch(`https://api.piloterr.com/v2/rockauto/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RockautoProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/rockauto/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.rockauto.com/en/moreinfo.php?pk=360657&cc=0&pt=5340"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.rockauto.com/en/moreinfo.php?pk=360657",
  "brand": "WIX",
  "price": 4.98,
  "title": "Height: 5.197 In; Spin-On Filter",
  "currency": "EUR",
  "image_url": "https://www.rockauto.com/info/39/51515.jpg",
  "product_id": "360657",
  "description": "Use Wix Premium For Severe Driving - Ideal match for synthetic and high mileage motor oils - Meets or exceeds OE recommended change inter…",
  "part_number": "51515",
  "price_display": "€4.98",
  "specifications": {
    "Class": "A",
    "Style": "Spin-On Lube Filter",
    "Height": "5.178 IN; 5.197 IN",
    "Micron": "21.00 Micron",
    "Duty Type": "LD",
    "Flow Rate": "7-9 GPM",
    "Beta Ratio": "2/20=6/20",
    "Thread Size": "3/4-16 IN",
    "Burst Pressure": "290 PSI",
    "Media Material": "Enhanced Cellulose; Synthetic Blend",
    "Inner Diameter Top": "Closed",
    "Outer Diameter Top": "3.661 IN",
    "Anti-Drain Back Valve": "Yes",
    "Bypass Relief Valve Setting": "8-11 PSI"
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | Canonical URL of the part page. |
| `brand` | string | Manufacturer. |
| `price` | number | Listed price, or null. |
| `title` | string | Short description of the part. |
| `currency` | string | Currency code of the price, or null. |
| `image_url` | string | Image of the part, or null. |
| `product_id` | string | RockAuto part key (pk). |
| `description` | string | Text of the More Information block, or null. |
| `part_number` | string | Manufacturer part number. |
| `price_display` | string | Price as shown on the page, or null. |
| `specifications` | object | Specification table as name and value pairs, empty when the page has none. |
| `specifications.Class` | string |  |
| `specifications.Style` | string |  |
| `specifications.Height` | string |  |
| `specifications.Micron` | string |  |
| `specifications.Duty Type` | string |  |
| `specifications.Flow Rate` | string |  |
| `specifications.Beta Ratio` | string |  |
| `specifications.Thread Size` | string |  |
| `specifications.Burst Pressure` | string |  |
| `specifications.Media Material` | string |  |
| `specifications.Inner Diameter Top` | string |  |
| `specifications.Outer Diameter Top` | string |  |
| `specifications.Anti-Drain Back Valve` | string |  |
| `specifications.Bypass Relief Valve Setting` | string |  |

## RockAuto Search API

Search RockAuto by part number and get the matching car parts with brand, category, price, image and URL, to compare brands.

`GET | POST https://api.piloterr.com/v2/rockauto/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Part number, or a RockAuto part-search or catalog URL. |
| `page` | number | — | Page number added to a URL. A part-number search has one page. |
| `return_page_source` | boolean | — | When true, return the fetched HTML instead of JSON. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/rockauto/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "51515",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type RockautoSearch = {
  results?: {
    url?: string;
    brand?: string;
    price?: number;
    title?: string;
    category?: string;
    currency?: string;
    image_url?: string;
    product_id?: string;
    part_number?: string;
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
  "query": "51515",
});

const response = await fetch(`https://api.piloterr.com/v2/rockauto/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as RockautoSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/rockauto/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "51515"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.rockauto.com/en/moreinfo.php?pk=360657&cc=0&pt=5340",
      "brand": "WIX",
      "price": 4.98,
      "title": "Height: 5.197 In; Spin-On Filter",
      "category": "Oil Filter",
      "currency": "EUR",
      "image_url": "https://www.rockauto.com/info/39/51515__ra_m.jpg",
      "product_id": "360657",
      "part_number": "51515",
      "price_display": "€4.98"
    },
    {
      "url": "https://www.rockauto.com/en/moreinfo.php?pk=15016745&cc=0&pt=11564",
      "brand": "GATES",
      "price": 22.27,
      "title": "Molded",
      "category": "Coolant Hose / Pipe",
      "currency": "EUR",
      "image_url": "https://www.rockauto.com/info/64/51515-1_TOP_A__ra_m.jpg",
      "product_id": "15016745",
      "part_number": "51515",
      "price_display": "€22.27"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 4,
    "total_pages": 1,
    "total_results": 4
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Parts found, each with product_id, brand, part_number, title, category, url, image_url, price, price_display and currency. |
| `results[].url` | string |  |
| `results[].brand` | string |  |
| `results[].price` | number |  |
| `results[].title` | string |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].image_url` | string |  |
| `results[].product_id` | string |  |
| `results[].part_number` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next (URL of the next page or null). |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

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
- **One API key, hundreds of sources** — RockAuto plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=rockauto-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape RockAuto?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/rockauto/product` **100**, `/v2/rockauto/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=rockauto-scraper) for plans.

### What data does the RockAuto API return?

Each endpoint returns structured JSON: **RockAuto Product** — `url`, `brand`, `price`, `title`, `currency`, `image_url`; **RockAuto Search** — `results[]`, `results[].url`, `results[].brand`, `results[].price`, `results[].title`, `results[].category`.

### How do I paginate RockAuto results?

Use the `page` parameter and keep requesting while the response indicates more results.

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

- [About You Scraper API](https://github.com/piloterr/aboutyou-scraper)
- [Action Scraper API](https://github.com/piloterr/action-scraper)
- [Adidas Scraper API](https://github.com/piloterr/adidas-scraper)
- [Aeromotors Scraper API](https://github.com/piloterr/aeromotors-scraper)
- [Aldi Scraper API](https://github.com/piloterr/aldi-scraper)
- [Alibaba Scraper API](https://github.com/piloterr/alibaba-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=rockauto-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=rockauto-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=rockauto-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=rockauto-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>RockAuto is a trademark of its respective owner. This repository is not affiliated with or endorsed by RockAuto. Examples are released under the MIT license.</sub>
