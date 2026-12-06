require 'rails_helper'

RSpec.describe "Facilities", type: :request do

  let!(:facility) do
    Facility.create!(name: "Library")
  end

  let!(:staff) do
    User.create!(
      email: "staff@test.com",
      username: "staff",
      password: "password",
      role: :staff,
      facility: facility
    )
  end

  before do
    post "/login", params: {
      email: staff.email,
      password: "password"
    }
  end

  it "shows facility page" do
    get "/facilities/#{facility.id}"

    expect(response).to have_http_status(:success)
  end

end