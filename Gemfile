source "https://rubygems.org"

# Bundle edge Rails
gem "rails", github: "rails/rails", branch: "main"
# The modern asset pipeline for Rails
gem "propshaft"
# SQLite for development/test
gem "sqlite3", ">= 2.1"
# PostgreSQL for production
gem "pg", "~> 1.6"
# Puma web server
gem "puma", ">= 5.0"
# JavaScript with ESM import maps
gem "importmap-rails"
# Hotwire's SPA-like page accelerator
gem "turbo-rails"
# Hotwire's modest JavaScript framework
gem "stimulus-rails"
# Tailwind CSS
gem "tailwindcss-rails"
# Build JSON APIs with ease
gem "jbuilder"

# Active Model has_secure_password
gem "bcrypt", "~> 3.1.7"

# Auth — machina-auth (public gem on rubygems.org). It speaks the Machina
# Console SSO protocol; point it at your own identity service via
# MACHINA_IDENTITY_URL, or swap it for Devise / Rails 8 built-in auth /
# OmniAuth. See docs/DEPLOYMENT.md and the auth notes in README.md.
gem "machina-auth", "1.0.2", require: "machina"

# Windows zoneinfo
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Database-backed adapters for Rails.cache, Active Job, and Action Cable
gem "solid_cache"
gem "solid_queue"
gem "solid_cable"
gem "mission_control-jobs"

# Pagination
gem "pagy"

# Service objects
gem "servus"
gem "dry-initializer"

# LLM stack — Raix + OpenRouter + RubyLLM (Claude / OpenAI / Gemini)
gem "raix", "~> 2.0"
gem "open_router"
gem "ruby_llm"

# HTTP client
gem "faraday"
gem "faraday-multipart"
gem "faraday-retry"

# Markdown rendering
gem "redcarpet"

# Component-based views
gem "view_component"

# State machines for AR models
gem "state_machines-activerecord"

# Error tracking
gem "sentry-ruby"
gem "sentry-rails"

# Boot performance
gem "bootsnap", require: false

# HTTP asset caching/compression and X-Sendfile acceleration in front of Puma
gem "thruster", require: false

# Image variants (Active Storage)
gem "image_processing", "~> 2.1"

# S3 adapter (production)
gem "aws-sdk-s3", require: false

group :development, :test do
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Security
  gem "brakeman", require: false
  gem "bundler-audit", require: false

  # Linting
  gem "rubocop-rails-omakase", require: false

  # Testing
  gem "rspec-rails"
  gem "webmock"
  gem "vcr"
end

group :development do
  gem "web-console"
  # Foreman drives the Procfile.dev fleet (web + css + worker)
  gem "foreman"
  # Auto-load .env at Rails boot
  gem "dotenv-rails"
end

gem "concise_errors", github: "obie/concise_errors"
