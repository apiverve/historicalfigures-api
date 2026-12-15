# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_historicalfigures"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "Historical Figures API - Ruby Client"
  spec.description   = "Historical Figures returns facts about famous people from history: birth and death dates and places, nationality, occupations, era and the centuries they lived in. Search by name, or browse the best-known figures by occupation, country and century, for example 19th-century French painters. Paid plans add what each person is known for, positions held, awards and education. Covers rulers, scientists, artists, writers, explorers, religious and military leaders from antiquity to the 20th century."
  spec.homepage      = "https://apiverve.com/marketplace/historicalfigures?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/historicalfigures-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/historicalfigures"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
