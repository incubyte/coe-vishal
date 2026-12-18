class AddRefillsRemainingToPrescriptions < ActiveRecord::Migration[8.1]
  def change
    add_column :prescriptions, :refills_remaining, :integer, null: false, default: 0
  end
end
