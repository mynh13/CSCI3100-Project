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

  it "shows facility sorted by oldest" do
    get "/facilities/#{facility.id}", params: {
      sort: "oldest"
    }

    expect(response).to have_http_status(:success)
  end

  it "shows facility sorted by newest" do
    get "/facilities/#{facility.id}", params: {
      sort: "newest"
    }

    expect(response).to have_http_status(:success)
  end

  it "shows facility sorted by name asc" do
    get "/facilities/#{facility.id}", params: {
      sort: "name_asc"
    }

    expect(response).to have_http_status(:success)
  end

  it "shows facility sorted by name desc" do
    get "/facilities/#{facility.id}", params: {
      sort: "name_desc"
    }

    expect(response).to have_http_status(:success)
  end

  it "shows facility sorted by status asc" do
    get "/facilities/#{facility.id}", params: {
      sort: "status_asc"
    }

    expect(response).to have_http_status(:success)
  end
end