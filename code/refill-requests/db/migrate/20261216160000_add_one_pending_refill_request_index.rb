class AddOnePendingRefillRequestIndex < ActiveRecord::Migration[8.1]
  # The model validation gives a clear error in the normal case, but two
  # simultaneous requests can both pass it. This partial unique index makes
  # PostgreSQL refuse the second pending request for a prescription.
  def change
    add_index :refill_requests, :prescription_id,
              unique: true,
              where: "status = 'pending'",
              name: "index_refill_requests_one_pending_per_prescription"
  end
end
