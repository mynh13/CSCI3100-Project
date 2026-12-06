require 'rails_helper'

RSpec.describe "Users", type: :request do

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
            email: "john@test.com",
            username: "john",
            password: "password",
            password_confirmation: "password"
          }
        }
      }.to change(User, :count).by(1)

      expect(User.last.role).to eq("normal_user")
    end
  end

end