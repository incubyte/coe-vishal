class Clinic < ApplicationRecord
  has_many :patients, dependent: :restrict_with_exception
  has_many :clinicians, dependent: :restrict_with_exception

  validates :name, presence: true
end
