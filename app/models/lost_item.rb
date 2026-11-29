class LostItem < ApplicationRecord
  enum :status, {
    available: 0,
    claim_pending: 1,
    collecting: 2,
    collected: 3
  }
  belongs_to :facility
end
