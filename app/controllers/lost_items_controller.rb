class LostItemsController < ApplicationController
  before_action :require_login
  before_action :require_admin_or_staff, only: [:new]

  def new
    @lost_item = LostItem.new
  end

  def create
    @lost_item = LostItem.new(item_params)
    @lost_item.status = :available
    @lost_item.facility = current_user.facility
    if @lost_item.save
      render :new, notice: "Successfully add a new item"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    
  end

  private
    def item_params
      params.require(:lost_item).permit(:name, :description, :found_date, :category, :photo)
    end 
end
