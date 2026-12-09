class AdminController < ApplicationController

  before_action :require_login
  before_action :require_admin
  def index
    @facilities = Facility.all
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    @user.valid?
    if params[:user][:facility_name].blank?
      @user.errors.add(:base, "Facility name can't be blank")
    end

    
    facility = Facility.find_or_create_by(name: params[:user][:facility_name].strip) unless params[:user][:facility_name].blank?
    
    @user.role = :staff
    @user.facility = facility
    if @user.errors.empty? && @user.save
      redirect_to admin_path, notice: "Staff Account Created Successfully."
    else
      render :new, status: :unprocessable_content
    end
  end


  private
    def user_params
        params.require(:user).permit(:email, :username, :password, :password_confirmation)
    end

end
