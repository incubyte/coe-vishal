class AddRefillsRemainingCheckToPrescriptions < ActiveRecord::Migration[8.1]
  def change
    add_check_constraint :prescriptions, "refills_remaining >= 0", name: "refills_remaining_not_negative"
  end
end
