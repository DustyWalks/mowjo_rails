source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 7.2.0"

# The original asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"

# Use sqlite3 as the database for Active Record
gem "sqlite3", ">= 1.4", group: [:development, :test]
gem "pg", group: :production
gem "pg", group: :production
# gem "or-tools" # Fails on Windows, using simplified routing for now

# Use Puma as the app server
gem "puma", ">= 5.0"

# Use JavaScript with import maps [https://github.com/rails/importmap-rails]
gem "importmap-rails"

# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"

# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"

# Use Redis adapter to run Action Cable in production
gem "redis", ">= 4.0"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Use simple efficient logging in production
gem "lograge"

gem "stripe"
gem "devise"
gem "httparty"
gem "whenever", require: false
gem "sidekiq"
# gem "gibbon" # Replaced by ActionMailer
# gem "twilio-ruby" # Replaced by ActionMailer
gem "fiddle"
gem "chartkick"
gem "groupdate"
gem "pdfkit"
gem "wkhtmltopdf-binary"
gem "dotenv-rails", groups: [:development, :test]
gem "cancancan"
gem "split", require: "split/dashboard"
gem "geocoder"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ]
  gem "letter_opener"
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem "capybara"
  gem "selenium-webdriver"
end
