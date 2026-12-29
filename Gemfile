# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

def next?
  File.basename(__FILE__) == "Gemfile.next"
end

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false
gem 'next_rails'
gem 'panoptes-client'
# Use postgresql as the database for Active Record
gem 'pg', '~> 1.1'
# Use the Puma web server [https://github.com/puma/puma]
gem 'puma', '~> 6.0'
# Lock to 2.6 (which is compatible with both Activesupport 7.1 and ActiveSupport 7.2) . ActiveSupport 7.2 on initial update will bump json to 3.x, AND 7.2 passes quirks_mode to JSON, which json 3.x removed
gem 'json', '~> 2.6'
gem 'pundit'
if next?
  gem 'rails', '~> 7.2.4'
else
  gem 'rails', '~> 7.1.0'
end
# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin AJAX possible
gem 'rack-cors'
gem 'sentry-rails'
gem 'sentry-ruby'
# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[mingw mswin x64_mingw jruby]

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
# gem "jbuilder"

# Use Redis adapter to run Action Cable in production
# gem "redis", "~> 4.0"

# Use Kredis to get higher-level data types in Redis [https://github.com/rails/kredis]
# gem "kredis"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

group :production, :staging do
  gem 'newrelic_rpm'
end

group :development, :test do
  gem 'database_cleaner'
  gem 'debug', platforms: %i[mri mingw x64_mingw]
  gem 'factory_bot_rails'
  gem 'pry-byebug'
  gem 'rspec-rails'
  gem 'rubocop'
  gem 'simplecov', require: false
end

group :development do
  # Speed up commands on slow machines / big apps [https://github.com/rails/spring]
  gem 'spring'
end
