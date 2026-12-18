class RefillRequest < ApplicationRecord
  # Raised when a clinician tries to decide a request that is already decided.
  class NotPending < StandardError; end
  # Raised when approving would use a refill the prescription does not have.
  class NoRefillsRemaining < StandardError; end

  belongs_to :prescription
  belongs_to :decided_by, class_name: "Clinician", optional: true

  enum :status, { pending: "pending", approved: "approved" }, default: :pending, validate: true

  # A prescription may have at most one pending refill request.
  validates :prescription_id,
            uniqueness: { conditions: -> { pending }, message: "already has a pending refill request" },
            if: :pending?
  validate :prescription_has_refills_remaining, on: :create

  # Approves the request and uses up one of the prescription's refills.
  #
  # with_lock reloads the row with SELECT ... FOR UPDATE inside a transaction,
  # so a simultaneous approval waits here, then sees the request is no longer
  # pending. Checking before taking the lock would let both through.
  def approve!(clinician)
    with_lock do
      raise NotPending, "Refill request #{id} is already #{status}" unless pending?
      unless prescription.refills_remaining.positive?
        raise NoRefillsRemaining, "Prescription #{prescription_id} has no refills remaining"
      end

      update!(status: :approved, decided_by: clinician, decided_at: Time.current)
      # decrement! issues an atomic "SET refills_remaining = refills_remaining - 1".
      prescription.decrement!(:refills_remaining)
    end
  end

  def as_json(options = nil)
    super({ only: %i[id prescription_id status decided_by_id decided_at created_at] }.merge(options || {}))
  end

  private

  def prescription_has_refills_remaining
    return if prescription.nil? || prescription.refills_remaining.positive?

    errors.add(:prescription, :no_refills_remaining, message: "has no refills remaining")
  end
end
