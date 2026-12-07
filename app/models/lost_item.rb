class LostItem < ApplicationRecord
  has_one_attached :photo
  validates_presence_of :name, :found_date, :photo
  validates_uniqueness_of :name, scope: [:found_date, :description, :facility_id], case_sensitive: false

  enum :status, {
    available: 0,
    claim_pending: 1,
    collecting: 2,
    collected: 3
  }

  belongs_to :facility
  belongs_to :category
  has_one :claim
end
