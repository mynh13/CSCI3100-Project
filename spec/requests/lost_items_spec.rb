require 'rails_helper'

RSpec.describe "LostItems", type: :request do

  let!(:facility) do
    Facility.create!(name: "Library")
  end

  let!(:category) do
    Category.create!(name: "Electronics")
  end

  let!(:staff) do
    User.create!(
      email: "staff@test.com",
      username: "staff",
      password: "password",
      role: :staff,
      facility: facility
    )
  end

  before do
    post "/login", params: {
      email: staff.email,
      password: "password"
    }
  end

  describe "GET /lost_items" do
    it "loads index page" do
      get "/lost_items"

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /lost_items/new" do
    it "loads new page" do
      get "/lost_items/new?facility_id=#{facility.id}"

      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /lost_items" do
    it "creates a lost item using existing category" do

      file = fixture_file_upload(
        Rails.root.join("db/seed_images/wallet.jpg"),
        "image/jpeg"
      )

      expect {
        post "/lost_items", params: {
          lost_item: {
            name: "Wallet",
            description: "Black wallet",
            found_date: Date.today,
            category_id: category.id,
            photo: file,
            facility_id: facility.id
          }
        }
      }.to change(LostItem, :count).by(1)

      item = LostItem.last

      expect(item.status).to eq("available")
      expect(item.category).to eq(category)
      expect(item.facility).to eq(facility)
    end
  end

end