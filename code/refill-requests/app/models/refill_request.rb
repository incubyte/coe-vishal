class RefillRequest < ApplicationRecord
  belongs_to :prescription

  enum :status, { pending: "pending" }, default: :pending, validate: true

  # A prescription may have at most one pending refill request.
  validates :prescription_id,
            uniqueness: { conditions: -> { pending }, message: "already has a pending refill request" },
            if: :pending?
end
