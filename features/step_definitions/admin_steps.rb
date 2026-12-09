
And("I visit admin page") do
  visit admin_path
end

When("I visit create staff account page") do
  visit new_admin_path
end

And("I create account") do
  fill_in "Username", with: "staff"
  fill_in "Email", with: "staff@test.com"
  fill_in "Password", with: "staffpassword"
  fill_in "Password confirmation", with: "staffpassword"
  fill_in "Facility name", with: "YIA"
end