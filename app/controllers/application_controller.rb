class ApplicationController < ActionController::Base
  private
    def require_login
      unless session[:user_id]
        redirect_to login_path, alert: "Please log in first."
      end
    end
    helper_method :current_user

    def current_user
      @current_user ||= User.find_by(id: session[:user_id])
    end
    def require_admin
      unless current_user&.admin?
        redirect_to lostItems_path, alert: "You are not authorized."
      end
    end

    def redirect_if_logged_in
      return unless current_user

      if current_user.staff?
        redirect_to facility_path(current_user.facility)
      else
        redirect_to lostItems_path
      end
    end
end
