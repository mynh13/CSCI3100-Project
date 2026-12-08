require 'rails_helper'

RSpec.describe "Users", type: :request do
  let!(:user) do
    User.create!(
      email: "john@test.com",
      username: "john",
      password: "password",
      role: :normal_user
    )
  end

  describe "GET /signup" do
    it "returns success" do
      get "/signup"

      expect(response).to have_http_status(:success)
    end
  end

  describe "POST /users" do
    it "creates a normal user" do
      expect {
        post "/users", params: {
          user: {
            email: "new@test.com",
            username: "newuser",
            password: "password",
            password_confirmation: "password"
          }
        }
      }.to change(User, :count).by(1)

      expect(User.last.role).to eq("normal_user")
    end
  end

  describe "GET /profile" do
    it "shows user profile" do
      post "/login", params: {
        email: user.email,
        password: "password"
      }

      get "/profile"

      expect(response).to have_http_status(:success)
    end
  end

  describe "GET /profile/edit" do
    it "shows edit profile page" do
      post "/login", params: {
        email: user.email,
        password: "password"
      }

      get "/profile/edit"

      expect(response).to have_http_status(:success)
    end
  end

  describe "PATCH /profile" do
    it "updates username" do
      post "/login", params: {
        email: user.email,
        password: "password"
      }

      patch "/profile", params: {
        user: {
          username: "newname"
        }
      }

      expect(user.reload.username).to eq("newname")
    end

    it "updates contact number" do
      post "/login", params: {
        email: user.email,
        password: "password"
      }

      patch "/profile", params: {
        user: {
          contact_number: "12345678"
        }
      }

      expect(user.reload.contact_number).to eq("12345678")
    end
  end
end