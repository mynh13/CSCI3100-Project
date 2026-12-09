
Given("a {word} exists") do |role|
  content = {
    email: "#{role}@test.com",
    username: "#{role}",
    password: "#{role}password123",
    role: role
  }

  if role == "staff"
    @facility = Facility.create!(name: "Library")
    content[:facility] = @facility
  end

  @user = User.create!(content)
end

When("I visit the login page") do
  visit login_path
end

And("I fill in my email and password") do
  fill_in "Email", with: @user.email
  fill_in "Password", with: @user.password
end

And("I fill in my wrong email and password") do
  fill_in "Email", with: "email@wrong.com"
  fill_in "Password", with: @user.password
end

And("I fill in my email and wrong password") do
  fill_in "Email", with: @user.email
  fill_in "Password", with: "wrongpassword"
end

And("I press {string}") do |button|
  click_button button
end

Then("I should visit lost item page") do
  expect(page).to have_current_path(lost_items_path)
end

Then("I should see {string}") do |text|
  expect(page).to have_content(text)
end