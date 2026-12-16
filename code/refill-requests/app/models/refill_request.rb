class RefillRequest < ApplicationRecord
  belongs_to :prescription

  enum :status, { pending: "pending" }, default: :pending, validate: true
end
