# Historical Figures API - PHP Package

Historical Figures returns facts about famous people from history: birth and death dates and places, nationality, occupations, era and the centuries they lived in. Search by name, or browse the best-known figures by occupation, country and century, for example 19th-century French painters. Paid plans add what each person is known for, positions held, awards and education. Covers rulers, scientists, artists, writers, explorers, religious and military leaders from antiquity to the 20th century.

## Installation

Install via Composer:

```bash
composer require apiverve/historicalfigures
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```php
<?php

require_once 'vendor/autoload.php';

use APIVerve\Historicalfigures\Client;

// Initialize the client
$client = new Client('YOUR_API_KEY');

// Make a request
$response = $client->execute([
    'name' => 'Abraham Lincoln',
    'id' => 'pr_4fjvpxf8',
    'occupation' => 'painter',
    'country' => 'France',
    'century' => '19',
    'limit' => 1
]);

// Print the response
print_r($response);
```


### Error Handling

```php
use APIVerve\Historicalfigures\Client;
use APIVerve\Historicalfigures\Exceptions\APIException;
use APIVerve\Historicalfigures\Exceptions\ValidationException;

try {
    $response = $client->execute(['name' => 'Abraham Lincoln', 'id' => 'pr_4fjvpxf8', 'occupation' => 'painter', 'country' => 'France', 'century' => '19', 'limit' => 1]);
    print_r($response['data']);
} catch (ValidationException $e) {
    echo "Validation error: " . implode(', ', $e->getErrors());
} catch (APIException $e) {
    echo "API error: " . $e->getMessage();
    echo "Status code: " . $e->getStatusCode();
}
```

### Debug Mode

```php
// Enable debug logging
$client = new Client(
    apiKey: 'YOUR_API_KEY',
    debug: true
);
```

## Example Response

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

## Requirements

- PHP 7.4 or higher
- Guzzle HTTP client

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/historicalfigures?utm_source=packagist&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/historicalfigures?utm_source=php&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/historicalfigures?utm_source=php&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This package is available under the [MIT License](LICENSE).
