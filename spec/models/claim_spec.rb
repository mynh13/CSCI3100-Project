require 'rails_helper'

RSpec.describe Claim, type: :model do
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

  it "requires contact number" do
    claim = Claim.new(
      user: user,
      lost_item: lost_item,
      evidence: "Student ID"
    )

    expect(claim).not_to be_valid
  end

  it "requires evidence or photo" do
    claim = Claim.new(
      user: user,
      lost_item: lost_item,
      contact_number: "12345678"
    )

    expect(claim).not_to be_valid
  end

  it "does not allow two claims for the same lost item" do
    Claim.create!(
      user: user,
      lost_item: lost_item,
      evidence: "Student Card",
      contact_number: "12345678"
    )

    duplicate = Claim.new(
      user: user,
      lost_item: lost_item,
      evidence: "Another proof",
      contact_number: "87654321"
    )

    expect(duplicate).not_to be_valid
  end
end