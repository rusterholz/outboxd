# frozen_string_literal: true

require_relative "lib/outboxd/version"

Gem::Specification.new do |spec|
  spec.name          = "outboxd"
  spec.version       = Outboxd::VERSION
  spec.authors       = ["Andy Rusterholz"]
  spec.email         = ["andyrusterholz@gmail.com"]

  spec.summary       = "A transactional outbox for Ruby with a pluggable dispatcher."
  spec.description = <<~DESC.gsub(/\s+/, " ").strip
    outboxd implements the transactional outbox pattern: stage events atomically
    alongside your database writes, then dispatch them to pluggable transports.
    Database-agnostic via ActiveRecord — PostgreSQL, MySQL, and SQLite are all
    first-class. The durability layer your message bus assumed you already had.
  DESC
  spec.homepage      = "https://github.com/rusterholz/outboxd"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/rusterholz/outboxd"
  spec.metadata["changelog_uri"] = "https://github.com/rusterholz/outboxd/blob/main/CHANGELOG.md"
  spec.metadata["rubygems_mfa_required"] = "true"

  # Explicit file list - audit before each release (see docs/development.md).
  # Maintainer-facing docs stay out of the packaged gem.
  excluded_docs = %w[internal development]
  spec.files = Dir.glob(
    %w[lib/**/* docs/**/* LICENSE.txt README.md CHANGELOG.md]
  ).reject { |f| excluded_docs.any? { |doc| f.include?("docs/#{doc}.md") } }
  spec.require_paths = ["lib"]

  # Dev dependencies are listed in the Gemfile.

  # Runtime dependencies
  spec.add_dependency "activerecord", ">= 6.1"
end
