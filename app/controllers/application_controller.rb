
class ApplicationController < ActionController::Base
  before_action :set_locale

  private

  def set_locale
    I18n.locale = extract_locale || I18n.default_locale
  end

  def extract_locale
    session[:locale] || params[:locale]
  end

  # Keep ?locale=xx on every URL Turbo visits/generates
  def default_url_options
    { locale: I18n.locale }
  end


end