class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :authenticate_user!
  before_action :set_current_language

  helper_method :current_language

  private

  def set_current_language
    @current_language = current_user&.selected_language
  end

  def current_language
    @current_language
  end

  def require_language_selection
    unless current_language
      redirect_to languages_path, alert: "Please select a language first"
    end
  end
end
