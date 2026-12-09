class FacilitiesController < ApplicationController
  
  before_action :require_login
  before_action :require_admin_or_staff
  def new
    @facility = Facility.new
  end

  def show
    @facility = Facility.find(params[:id])
    unless current_user.admin? || current_user.facility == @facility
      redirect_to facility_path(current_user.facility), alert: "You cannot acceess other facilities."
    end
    @lost_items = @facility.lost_items.includes(:claim)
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
end
