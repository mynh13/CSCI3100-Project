class LoginController < ApplicationController

  before_action :redirect_if_logged_in, only: [:new]
  def new
  
  end

  def create
    user = User.find_by(email: params[:email])
    if user.present?
      if user&.authenticate(params[:password])
        session[:user_id] = user.id

        if user.normal_user?
          redirect_to lostItems_path
        elsif user.staff?
          redirect_to facility_path(user.facility)
        elsif user.admin?
          redirect_to admin_path
        end
        
      else
        flash[:alert] = "Wrong email or password."
        render :new, status: :unprocessable_entity
      end
    else
      flash[:alert] = "Email not exist"
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logged out."
  end

end
