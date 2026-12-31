# frozen_string_literal: true

require_relative 'boot'

require 'rails/all'

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Eras
  class Application < Rails::Application
    attr_accessor :commit_id

    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Override: keep Rails 7 to_time behavior (offset only). load_defaults 8.0 sets :zone,
    # which is the Rails 8.1 behavior. Rails 8.0 warns about this setting until 8.1.
    config.active_support.to_time_preserves_timezone = :offset

    # Configuration for the application, engines, and railties goes here.
    #
    # These settings can be overridden in specific environments using the files
    # in config/environments, which are processed later.
    #
    # config.time_zone = "Central Time (US & Canada)"
    # config.eager_load_paths << Rails.root.join("extras")

    # Only loads a smaller set of middleware suitable for API only apps.
    # Middleware like session, flash, cookies can be added back manually.
    # Skip views, helpers and assets when generating a new resource.
    config.api_only = true
  end
end
