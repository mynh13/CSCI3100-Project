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
    if @lost_item.new_category.present?
      category = Category.find_or_create_by(name: @lost_item.new_category.strip)
      @lost_item.category = category
    elsif params[:lost_item][:category_id].present?
      category = Category.find(params[:lost_item][:category_id])
      @lost_item.category = category
    else
      @lost_item.valid?
      @lost_item.errors.add(:category, "must be selected or created")
    end

    if @lost_item.errors.empty? && @lost_item.save
      redirect_to createItems_path, notice: "Successfully add a new item"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    if current_user.staff?
      @lost_items = LostItem.where(facility: current_user.facility)
    else
      @lost_items = LostItem.all
    end
  end

  def edit
    @lost_item = LostItem.find(params[:id])
  end

  private
    def item_params
      params.require(:lost_item).permit(:name, :description, :found_date, :new_category, :photo)
    end 
end
