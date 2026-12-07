class FacilitiesController < ApplicationController
  
  before_action :require_login
  before_action :require_admin_or_staff
  def new
    @facility = Facility.new
  end
  def index
  end

  def show
    @facility = Facility.find(params[:id])
    @lost_items = @facility.lost_items.includes(:claim)
  end
end
