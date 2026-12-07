class UsersController < ApplicationController
  def new
    @user = User.new
    if session[:user_id]
      reset_session
    end
  end

  def create
    @user = User.new(user_params)
    @user.role = :normal_user
    if @user.save
      redirect_to login_path, notice: "Successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def user_params
        params.require(:user).permit(:email, :username, :password, :password_confirmation, :contact_number)
    end
end
