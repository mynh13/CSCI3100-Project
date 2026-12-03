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
        redirect_to lost_items_path, alert: "You are not admin."
      end
    end

    def require_admin_or_staff
      unless current_user&.admin? || current_user&.staff?
        redirect_to lost_items_path, alert: "You are not admin or staff."
      end
    end

    def redirect_if_logged_in
      if current_user
        redirect_to lost_items_path, alert: "This is not allowed."
      end
    end
end
