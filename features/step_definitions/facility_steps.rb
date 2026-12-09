
And("I login as a staff") do
  visit login_path
  fill_in "Email", with: @user.email
  fill_in "Password", with: @user.password
  click_button "Login"
end

And("I visit the facility page") do
  visit facility_path(@facility)
end

And("a {word} claim exists") do |status|
  normal_user = User.create!(
                  email: "user@test.com",
                  username: "user",
                  password: "password123",
                  role: :normal_user
                )
  category = Category.create!(name: "Electronics")
  @facility = Facility.create!(name: "Library") unless @facility.present?

  item = LostItem.new(
    name: "Wallet",
    found_date: Date.today,
    facility: @facility,
    category: category,
    status: status
  )

  item.photo.attach(
    io: File.open(Rails.root.join("db/seed_images/wallet.jpg")),
    filename: "wallet.jpg",
    content_type: "image/jpeg"
  )

  item.save!

  @claim = Claim.create!(
            evidence: "evidence",
            contact_number: "12345678",
            user: normal_user,
            lost_item: item
          )
end

When("I visit the lost item create page") do
  visit new_lost_item_path(facility_id: @facility.id)
end

When("I visit the lost item edit page") do
  visit edit_lost_item_path(@lost_item)
end

And("I fill in the information") do
  fill_in "Name", with: "phone"
  fill_in "Description", with: "Iphone 18"
  fill_in "Found date", with: "2026-12-2"
  attach_file "Photo", Rails.root.join("db/seed_images/wallet.jpg")
end

And("I fill in new category") do
  fill_in "Or create a new category", with: "electronics"
end

And("a category {word} exists") do |name|
  Category.create!(name: name)
end

And("I select {word} as a category") do |category_name|
  find("#lost_item_category_id").select(category_name)
end

And("I change the description") do
  fill_in "Description", with: "have many money inside"
end