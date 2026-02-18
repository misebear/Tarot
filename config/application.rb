require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module Tarot
  class Application < Rails::Application
    config.load_defaults 7.1

    # Timezone
    config.time_zone = "Asia/Seoul"
    config.active_record.default_timezone = :utc

    # Locale
    config.i18n.default_locale = :ko
    config.i18n.available_locales = [:ko, :en]

    # Autoload paths
    config.autoload_paths += %W[#{config.root}/app/services]

    # Active Job
    config.active_job.queue_adapter = :sidekiq

    # Generators
    config.generators do |g|
      g.test_framework :rspec
      g.fixture_replacement :factory_bot, dir: "spec/factories"
      g.stylesheets false
      g.javascripts false
      g.helper false
    end
  end
end
