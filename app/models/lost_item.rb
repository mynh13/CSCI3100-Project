class LostItem < ApplicationRecord
  validates_presence_of :name, :found_date, :category, :photo

  enum :status, {
    available: 0,
    claim_pending: 1,
    collecting: 2,
    collected: 3
  }
  has_one_attached :photo

  belongs_to :facility
end
