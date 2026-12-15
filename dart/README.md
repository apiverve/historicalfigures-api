# Historical Figures API - Dart/Flutter Client

Historical Figures returns facts about famous people from history: birth and death dates and places, nationality, occupations, era and the centuries they lived in. Search by name, or browse the best-known figures by occupation, country and century, for example 19th-century French painters. Paid plans add what each person is known for, positions held, awards and education. Covers rulers, scientists, artists, writers, explorers, religious and military leaders from antiquity to the 20th century.

[![pub package](https://img.shields.io/pub/v/apiverve_historicalfigures.svg)](https://pub.dev/packages/apiverve_historicalfigures)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [Historical Figures API](https://apiverve.com/marketplace/historicalfigures?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_historicalfigures: ^1.2.8
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_historicalfigures/apiverve_historicalfigures.dart';

void main() async {
  final client = HistoricalfiguresClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'name': 'Abraham Lincoln',
      'id': 'pr_4fjvpxf8',
      'occupation': 'painter',
      'country': 'France',
      'century': '19',
      'limit': 1
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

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

## API Reference

- **API Home:** [Historical Figures API](https://apiverve.com/marketplace/historicalfigures?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/historicalfigures](https://docs.apiverve.com/ref/historicalfigures?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
