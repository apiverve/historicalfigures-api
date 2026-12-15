# Historical Figures API - Ruby Gem

Historical Figures returns facts about famous people from history: birth and death dates and places, nationality, occupations, era and the centuries they lived in. Search by name, or browse the best-known figures by occupation, country and century, for example 19th-century French painters. Paid plans add what each person is known for, positions held, awards and education. Covers rulers, scientists, artists, writers, explorers, religious and military leaders from antiquity to the 20th century.

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'apiverve_historicalfigures'
```

And then execute:

```bash
$ bundle install
```

Or install it yourself as:

```bash
$ gem install apiverve_historicalfigures
```

## Getting Started

Get your API key at [APIVerve](https://apiverve.com)

### Basic Usage

```ruby
require 'apiverve_historicalfigures'

# Initialize the client
client = APIVerve::Historicalfigures::Client.new(api_key: "YOUR_API_KEY")

# Make a request
response = client.execute({
  name: "Abraham Lincoln",
  id: "pr_4fjvpxf8",
  occupation: "painter",
  country: "France",
  century: "19",
  limit: 1
})

# Print the response
puts response
```


### Error Handling

```ruby
begin
  response = client.execute({ name: "Abraham Lincoln", id: "pr_4fjvpxf8", occupation: "painter", country: "France", century: "19", limit: 1 })
  puts response["data"]
rescue APIVerve::Historicalfigures::ValidationError => e
  puts "Validation error: #{e.errors.join(', ')}"
rescue APIVerve::Historicalfigures::APIError => e
  puts "API error: #{e.message}"
  puts "Status code: #{e.status_code}"
end
```

### Debug Mode

```ruby
# Enable debug logging
client = APIVerve::Historicalfigures::Client.new(
  api_key: "YOUR_API_KEY",
  debug: true
)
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

## Documentation

For more information, visit the [API Documentation](https://docs.apiverve.com/ref/historicalfigures?utm_source=rubygems&utm_medium=referral&utm_content=readme).

## Support

- Website: [https://apiverve.com/marketplace/historicalfigures?utm_source=ruby&utm_medium=referral&utm_content=readme](https://apiverve.com/marketplace/historicalfigures?utm_source=ruby&utm_medium=referral&utm_content=readme)
- Email: hello@apiverve.com

## License

This gem is available under the [MIT License](LICENSE).
