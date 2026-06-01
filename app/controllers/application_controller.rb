class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :require_login

  helper_method :current_user

private

  def current_user
    @current_user ||= AuthExoUser.find_by(id: session[:auth_exo_user_id])
  end

  def require_login
    unless current_user
      redirect_to auth_exo_login_path, alert: "Please log in"
    end
  end
end
