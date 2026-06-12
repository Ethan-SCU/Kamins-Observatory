class ApplicationController < ActionController::Base
  allow_browser versions: :modern
  stale_when_importmap_changes

  helper_method :current_user, :logged_in?

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    unless logged_in?
      flash[:alert] = "You must be logged in to do that."
      redirect_to login_path
    end
  end

  def require_owner(resource_user_id)
    unless current_user&.id == resource_user_id || current_user&.admin?
      flash[:alert] = "You are not authorized to do that."
      redirect_to root_path
    end
  end
end
