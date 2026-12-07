class User < ApplicationRecord
  has_secure_password
  validates_presence_of :email, :username
  validates_uniqueness_of :email

  enum :role, {
    normal_user: 0,
    staff: 1,
    admin: 2
  }

  attr_accessor :facility_name
  belongs_to :facility, optional: true
  has_many :claims
end
