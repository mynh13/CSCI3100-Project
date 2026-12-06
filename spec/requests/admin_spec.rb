require 'rails_helper'

RSpec.describe "Admin", type: :request do

  let!(:admin) do
    User.create!(
      email: "admin@test.com",
      username: "admin",
      password: "password",
      role: :admin
    )
  end

  before do
    post "/login", params: {
      email: admin.email,
      password: "password"
    }
  end

  it "shows admin page" do
    get "/admin"

    expect(response).to have_http_status(:success)
  end

  it "creates a staff account" do
    expect {
      post "/admin", params: {
        user: {
          email: "staff@test.com",
          username: "staff",
          password: "password",
          password_confirmation: "password",
          facility_name: "Library"
        }
      }
    }.to change(User, :count).by(1)

    expect(User.last.staff?).to be true
  end

end