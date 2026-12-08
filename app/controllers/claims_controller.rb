class ClaimsController < ApplicationController
  def new
    @lost_item = LostItem.find(params[:lost_item_id])
    @claim = Claim.new
  end
  def create
    @claim = Claim.new(claim_params)
    @lost_item = LostItem.find(params[:lost_item_id])
    @claim.user = current_user
    @claim.lost_item = @lost_item
    
    if @claim.errors.empty? && @claim.save
      @lost_item.status = :claim_pending
      @lost_item.save
      redirect_to lost_items_path, notice: "Successfully claim an item"
    else
      render :new, status: :unprocessable_content
    end
  end

  def edit
    @claim = Claim.find(params[:id])
  end

  def update
    @claim = Claim.find(params[:id])
    if @claim.update(claim_params)
      redirect_to profile_path, notice: "Claim updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def accepted
    @claim = Claim.find(params[:id])
    @lost_item = LostItem.find(params[:lost_item_id])
    @claim.lost_item.update(status: :collecting)
    redirect_back fallback_location: facility_path(@lost_item.facility), notice: "Claim accepted."
  end

  def rejected
    @claim = Claim.find(params[:id])
    @lost_item = LostItem.find(params[:lost_item_id])
    @lost_item.update(status: :available)
    @claim.destroy
    redirect_back fallback_location: facility_path(@lost_item.facility), notice: "Claim rejected."
  end

  def collected
    @claim = Claim.find(params[:id])
    @lost_item = LostItem.find(params[:lost_item_id])
    @lost_item.update(status: :collected)
    @claim.destroy
    redirect_back fallback_location: facility_path(@lost_item.facility), notice: "Claim collected."
  end

  private
    def claim_params
      params.require(:claim).permit(:evidence, :contact_number)
    end
end
