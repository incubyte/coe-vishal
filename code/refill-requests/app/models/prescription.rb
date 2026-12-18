class Prescription < ApplicationRecord
  belongs_to :patient
  has_many :refill_requests, dependent: :restrict_with_exception

  validates :medication, presence: true
end
