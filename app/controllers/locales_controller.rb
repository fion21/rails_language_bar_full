class LocalesController < ApplicationController
  skip_before_action :verify_authenticity_token

  def update
    if I18n.available_locales.map(&:to_s).include?(params[:locale])
      session[:locale] = params[:locale]
    end

    respond_to do |format|
      format.turbo_stream { render turbo_stream: turbo_stream.replace("language_bar", partial: "shared/language_bar") }
      format.html         { redirect_back fallback_location: root_path }
    end
  end
end
