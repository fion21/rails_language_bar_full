

Rails.application.routes.draw do
  # Root page (shows the language bar and greeting)
  root "home#index"

  # Locale switcher (English ⇄ Thai)
  post "/", to: "locales#update", as: :update_locale

  # ---- optional/demo routes below ----
  # If you later create a WelcomeController and still want to see it:
  # get "welcome/index"
end

