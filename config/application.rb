require_relative "boot"
require "rails/all"

Bundler.require(*Rails.groups)

module RailsLanguageBarFull
  class Application < Rails::Application
    config.load_defaults 7.1

    # --- your custom settings go here ---
    config.i18n.available_locales = %i[en th]
    config.i18n.default_locale    = :en
    # ------------------------------------

  end # <- closes class Application
end     # <- closes module RailsLanguageBarFull
