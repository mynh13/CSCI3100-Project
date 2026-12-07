class Claim < ApplicationRecord
  has_one_attached :evidence_photo
  validates_uniqueness_of :lost_item_id
  validate :evidence_or_photo_present
  validates_presence_of :contact_number

  enum :status, {
    pending: 0,
    accepted: 1,
    rejected: 2
  }

  belongs_to :user
  belongs_to :lost_item

  private
    def evidence_or_photo_present
      return if evidence.present? || evidence_photo.attached?
      errors.add(:base, "Please provide either evidence text or an evidence photo.")
    end
end
