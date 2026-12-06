require 'rails_helper'

RSpec.describe "Authentication", type: :request do

  it "redirects unauthenticated user" do
    get "/lost_items"

    expect(response).to redirect_to("/login")
  end

  it "blocks normal user from admin page" do

    user = User.create!(
      email: "user@test.com",
      username: "user",
      password: "password",
      role: :normal_user
    )

    post "/login", params: {
      email: user.email,
      password: "password"
    }

    get "/admin"

    expect(response).to redirect_to(lost_items_path)
  end

end