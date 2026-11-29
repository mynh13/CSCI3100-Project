class ApplicationController < ActionController::Base
  private
    def require_login
      unless session[:user_id]
        redirect_to login_path, alert: "Please log in first."
      end
    end
end
