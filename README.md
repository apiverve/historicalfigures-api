# [Historical Figures API](https://apiverve.com/marketplace/historicalfigures?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

Historical Figures returns facts about famous people from history: birth and death dates and places, nationality, occupations, era and the centuries they lived in. Search by name, or browse the best-known figures by occupation, country and century, for example 19th-century French painters. Paid plans add what each person is known for, positions held, awards and education. Covers rulers, scientists, artists, writers, explorers, religious and military leaders from antiquity to the 20th century.

The Historical Figures API provides a simple, reliable way to integrate historical figures functionality into your applications. Built for developers who need production-ready historical figures capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/historicalfigures?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/historicalfigures?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/historicalfigures)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.HistoricalFigures)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-historicalfigures/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_historicalfigures)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/historicalfigures)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_historicalfigures)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callHistoricalFiguresAPI() {
    try {
        const params = new URLSearchParams({
            name: 'Abraham Lincoln',
            id: 'pr_4fjvpxf8',
            occupation: 'painter',
            country: 'France',
            century: '19'
        });

        const response = await fetch(`https://api.apiverve.com/v1/historicalfigures?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callHistoricalFiguresAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/historicalfigures?name=Abraham%20Lincoln&id=pr_4fjvpxf8&occupation=painter&country=France&century=19" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/historicalfigures
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/historicalfigures) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.HistoricalFigures
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.HistoricalFigures) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-historicalfigures
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-historicalfigures/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_historicalfigures
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_historicalfigures) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/historicalfigures
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/historicalfigures) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_historicalfigures
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_historicalfigures) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:historicalfigures-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/historicalfigures-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [Historical Figures API](https://apiverve.com/marketplace/historicalfigures?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/historicalfigures](https://docs.apiverve.com/ref/historicalfigures)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The Historical Figures API is commonly used for:

- **Web Applications** - Add historical figures features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with historical figures capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the Historical Figures API:

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "query": "Abraham Lincoln",
    "count": 1,
    "people": [
      {
        "id": "pr_4fjvpxf8",
        "name": "Abraham Lincoln",
        "description": "president of the United States from 1861 to 1865 (born 1809–1865)",
        "gender": "male",
        "birthDate": "1809-02-12",
        "birthYear": 1809,
        "birthPlace": "Sinking Spring Farm",
        "deathDate": "1865-04-15",
        "deathYear": 1865,
        "deathPlace": "Petersen House",
        "ageAtDeath": 56,
        "era": "Modern",
        "centuries": [
          "19th century"
        ],
        "nationality": [
          "United States"
        ],
        "occupations": [
          "writer",
          "politician",
          "lawyer",
          "farmer",
          "military officer",
          "statesperson",
          "postmaster"
        ],
        "knownFor": [
          "Gettysburg Address"
        ],
        "positionsHeld": [
          "President of the United States",
          "President-elect of the United States",
          "president",
          "United States representative",
          "member of the Illinois House of Representatives"
        ],
        "awards": [],
        "education": [],
        "alsoKnownAs": [
          "President Lincoln",
          "Uncle Abe"
        ]
      }
    ],
    "dataAsOf": "2026-12-03"
  }
}
```

---

## Support & Community

- 🏠 **API Home**: [Historical Figures API](https://apiverve.com/marketplace/historicalfigures?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.
