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

  def show
    @user = current_user
    @claims = Claim.where(user: @user)
  end

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    if @user.update(user_params)
      redirect_to profile_path, notice: "Personal information updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def user_params
        params.require(:user).permit(:email, :username, :password, :password_confirmation, :contact_number)
    end
end
