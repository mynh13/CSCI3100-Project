class LostItemsController < ApplicationController
  before_action :require_login
  before_action :require_admin_or_staff, only: [:new]

  def new
    @facility = Facility.find(params[:facility_id])
    @lost_item = LostItem.new
  end

  def create
    
    @lost_item = LostItem.new(item_params)
    @lost_item.status = :available
    @facility = Facility.find(params[:lost_item][:facility_id])
    @lost_item.facility = @facility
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
      redirect_to new_lost_item_path(facility_id: @facility.id), notice: "Successfully add a new item"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def index
    if current_user.staff?
      @lost_items = LostItem.where(facility: current_user.facility)
    else
      @lost_items = LostItem.all
      @lost_items = @lost_items.where.not(status: :collected)
    end

    if params[:category_id].present?
      @category = Category.find(params[:category_id])
      @lost_items = @lost_items.where(category: @category)
    end

    if params[:facility_id].present?
      @facility = Facility.find(params[:facility_id])
      @lost_items = @lost_items.where(facility: @facility)
    end

    case params[:sort]
    when "oldest"
      @lost_items = @lost_items.order(found_date: :asc)
    when "newest"
      @lost_items = @lost_items.order(found_date: :desc)
    when "name_asc"
      @lost_items = @lost_items.order("LOWER(name) ASC")
    when "name_desc"
      @lost_items = @lost_items.order("LOWER(name) DESC")
    when "status_asc"
      @lost_items = @lost_items.order(status: :asc)
    else
      @lost_items = @lost_items.order(status: :desc)
    end
  end

  def edit
    @lost_item = LostItem.find(params[:id])
  end

  def update
    @lost_item = LostItem.find(params[:id])
    if @lost_item.update(item_params)
      redirect_to lost_items_path, notice: "Lost item updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private
    def item_params
      params.require(:lost_item).permit(:name, :description, :found_date, :new_category, :photo, :facility_id)
    end 
end
