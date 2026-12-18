class AddClinicianApproval < ActiveRecord::Migration[8.1]
  def change
    create_table :clinicians do |t|
      t.references :clinic, null: false, foreign_key: true
      t.string :name, null: false
      t.timestamps
    end

    add_reference :refill_requests, :decided_by, foreign_key: { to_table: :clinicians }
    add_column :refill_requests, :decided_at, :datetime
  end
end
