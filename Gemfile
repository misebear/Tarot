source "https://rubygems.org"
ruby "~> 3.2"

gem "rails", "~> 7.1"
gem "pg", "~> 1.5"
gem "puma", "~> 6.0"
gem "jbuilder"

# Frontend
gem "sprockets-rails"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"
gem "tailwindcss-rails"

# Auth
gem "devise", "~> 4.9"
gem "omniauth-google-oauth2"
gem "omniauth-rails_csrf_protection"

# AI
gem "ruby-openai", "~> 7.0"
gem "tiktoken_ruby"

# Utilities
gem "dotenv-rails", groups: [:development, :test]
gem "kaminari"
gem "friendly_id", "~> 5.5"
gem "meta-tags"
gem "sitemap_generator"
gem "image_processing", "~> 1.2"
gem "redis", "~> 5.0"

# Background Jobs
gem "sidekiq", "~> 7.0"

group :development, :test do
  gem "debug", platforms: %i[mri windows]
  gem "rspec-rails", "~> 6.0"
  gem "factory_bot_rails"
  gem "faker"
end

group :development do
  gem "web-console"
  gem "rack-mini-profiler"
  gem "spring"
  gem "annotate"
  gem "bullet"
  gem "better_errors"
  gem "binding_of_caller"
end

group :test do
  gem "shoulda-matchers"
  gem "database_cleaner-active_record"
  gem "webmock"
  gem "vcr"
end
