class Facility < ApplicationRecord
  has_many :lost_items
  has_many :users
end
