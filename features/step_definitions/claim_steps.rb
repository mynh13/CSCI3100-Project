And("a lost item exists") do
  facility = Facility.create!(name: "Library")
  category = Category.create!(name: "Electronics")

  item = LostItem.new(
    name: "Wallet",
    found_date: Date.today,
    facility: facility,
    category: category,
    status: :available
  )

  item.photo.attach(
    io: File.open(Rails.root.join("db/seed_images/wallet.jpg")),
    filename: "wallet.jpg",
    content_type: "image/jpeg"
  )

  item.save!

  @lost_item = item
end

Given("I am logged in as a normal user") do
  @user = User.create!(
    email: "user@test.com",
    username: "user",
    password: "password123",
    role: :normal_user
  )

  visit login_path

  fill_in "Email", with: @user.email
  fill_in "Password", with: "password123"

  click_button "Login"
end

When("I visit the claim page") do
  visit new_lost_item_claim_path(@lost_item)
end

When("I fill in claim information") do
  fill_in "Contact number", with: "12345678"
  fill_in "Give evidence in text", with: "Student ID"
end


When("I fill in claim information without contact number") do
  fill_in "Give evidence in text", with: "Student ID"
end