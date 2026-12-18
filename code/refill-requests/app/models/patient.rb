class Patient < ApplicationRecord
  belongs_to :clinic
  has_many :prescriptions, dependent: :restrict_with_exception

  validates :name, presence: true
end
