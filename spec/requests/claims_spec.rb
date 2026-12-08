require 'rails_helper'

RSpec.describe "Claims", type: :request do
  let(:facility) { Facility.create!(name: "Library") }

  let(:user) do
    User.create!(
      email: "user@test.com",
      username: "user",
      password: "password",
      role: :normal_user
    )
  end

  let(:category) do
    Category.create!(name: "Electronics")
  end

  let(:lost_item) do
    item = LostItem.new(
      name: "Wallet",
      found_date: Date.today,
      facility: facility,
      category: category
    )

    item.photo.attach(
      io: File.open(Rails.root.join("db/seed_images/wallet.jpg")),
      filename: "wallet.jpg",
      content_type: "image/jpeg"
    )

    item.save!
    item
  end

  before do
    post "/login", params: {
      email: user.email,
      password: "password"
    }
  end

  it "loads claim page" do
    get "/lost_items/#{lost_item.id}/claims/new"

    expect(response).to have_http_status(:success)
  end

  it "creates a claim" do
    expect {
      post lost_item_claims_path(lost_item), params: {
        claim: {
          evidence: "Student Card",
          contact_number: "12345678"
        }
      }
    }.to change(Claim, :count).by(1)

    expect(lost_item.reload.status).to eq("claim_pending")
  end

  it "accepts a claim" do
    claim = Claim.create!(
      user: user,
      lost_item: lost_item,
      evidence: "Student Card",
      contact_number: "12345678"
    )

    patch accepted_lost_item_claim_path(lost_item, claim)

    expect(lost_item.reload.status).to eq("collecting")
  end

  it "rejects a claim" do
    claim = Claim.create!(
      user: user,
      lost_item: lost_item,
      evidence: "Student Card",
      contact_number: "12345678"
    )

    patch rejected_lost_item_claim_path(lost_item, claim)

    expect(Claim.exists?(claim.id)).to be false
    expect(lost_item.reload.status).to eq("available")
  end

  it "marks item as collected" do
    claim = Claim.create!(
      user: user,
      lost_item: lost_item,
      evidence: "Student Card",
      contact_number: "12345678"
    )

    patch collected_lost_item_claim_path(lost_item, claim)

    expect(Claim.exists?(claim.id)).to be false
    expect(lost_item.reload.status).to eq("collected")
  end

end