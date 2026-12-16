class CreateCoreTables < ActiveRecord::Migration[8.1]
  def change
    create_table :clinics do |t|
      t.string :name, null: false
      t.timestamps
    end

    create_table :patients do |t|
      t.references :clinic, null: false, foreign_key: true
      t.string :name, null: false
      t.timestamps
    end

    create_table :prescriptions do |t|
      t.references :patient, null: false, foreign_key: true
      t.string :medication, null: false
      t.timestamps
    end

    create_table :refill_requests do |t|
      t.references :prescription, null: false, foreign_key: true
      t.string :status, null: false, default: "pending"
      t.timestamps
    end
  end
end
