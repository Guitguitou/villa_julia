require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module VillaJulia
  class Application < Rails::Application
    config.load_defaults 8.1

    config.time_zone = "Paris"
    config.i18n.default_locale = :fr
    config.i18n.available_locales = [:fr]

    config.autoload_lib(ignore: %w[assets tasks])
  end
end
