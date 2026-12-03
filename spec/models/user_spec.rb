require 'rails_helper'

RSpec.describe User, type: :model do

  it 'is invalid without email' do
    user = User.new(
      username: 'john'
    )

    expect(user).not_to be_valid
  end

  it 'is invalid without username' do
    user = User.new(
      email: 'john@test.com'
    )

    expect(user).not_to be_valid
  end

  it 'does not allow duplicate emails' do
    User.create!(
      email: 'john@test.com',
      username: 'john',
      password: 'password'
    )

    duplicate = User.new(
      email: 'john@test.com',
      username: 'mary',
      password: 'password'
    )

    expect(duplicate).not_to be_valid
  end

end
