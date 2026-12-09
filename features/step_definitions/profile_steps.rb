Given("I am logged in with the created account") do
  visit login_path

  fill_in "Email", with: @user.email
  fill_in "Password", with: @user.password

  click_button "Login"
end

When("I visit my profile page") do
  visit profile_path
end

Then("I should see my username") do
  expect(page).to have_content(@user.username)
end

When("I visit edit profile page") do
  visit profile_edit_path
end

When("I visit edit claim page") do
  visit edit_lost_item_claim_path(@claim.lost_item, @claim)
end

When("I update my contact number") do
  fill_in "Contact number", with: "12345678"
end