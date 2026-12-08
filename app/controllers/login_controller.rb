class LoginController < ApplicationController

  before_action :redirect_if_logged_in, only: [:new]
  def new
  
  end

  def create
    user = User.find_by(email: params[:email])
    if user.present?
      if user&.authenticate(params[:password])
        session[:user_id] = user.id

        redirect_to lost_items_path
        
      else
        flash.now[:alert] = "Wrong email or password."
        render :new, status: :unprocessable_content
      end
    else
      flash.now[:alert] = "Email not exist."
      render :new, status: :unprocessable_content
    end
  end

  def destroy
    reset_session
    redirect_to login_path, notice: "Logged out."
  end

end
