require 'rails_helper'

RSpec.describe "Login", type: :request do

  let!(:user) do
    User.create!(
      email: "test@test.com",
      username: "test",
      password: "password"
    )
  end

  it "shows login page" do
    get "/login"

    expect(response).to have_http_status(:success)
  end

  it "logs in with correct password" do
    post "/login", params: {
      email: "test@test.com",
      password: "password"
    }

    expect(response).to redirect_to(lost_items_path)
  end

  it "rejects wrong password" do
    post "/login", params: {
      email: "test@test.com",
      password: "wrong"
    }

    expect(response).to have_http_status(:unprocessable_entity)
  end
  it "rejects missing user" do
    post "/login", params: {
      email: "missing@test.com",
      password: "password"
    }

    expect(response).to have_http_status(:unprocessable_entity)
  end

  it "logs out successfully" do
    delete "/logout"

    expect(response).to redirect_to(login_path)
  end

end