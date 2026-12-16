# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_12_16_160000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "clinicians", force: :cascade do |t|
    t.bigint "clinic_id", null: false
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["clinic_id"], name: "index_clinicians_on_clinic_id"
  end

  create_table "clinics", force: :cascade do |t|
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "patients", force: :cascade do |t|
    t.bigint "clinic_id", null: false
    t.string "name", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["clinic_id"], name: "index_patients_on_clinic_id"
  end

  create_table "prescriptions", force: :cascade do |t|
    t.bigint "patient_id", null: false
    t.string "medication", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "refills_remaining", default: 0, null: false
    t.index ["patient_id"], name: "index_prescriptions_on_patient_id"
    t.check_constraint "refills_remaining >= 0", name: "refills_remaining_not_negative"
  end

  create_table "refill_requests", force: :cascade do |t|
    t.bigint "prescription_id", null: false
    t.string "status", default: "pending", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "decided_by_id"
    t.datetime "decided_at"
    t.index ["decided_by_id"], name: "index_refill_requests_on_decided_by_id"
    t.index ["prescription_id"], name: "index_refill_requests_on_prescription_id"
    t.index ["prescription_id"], name: "index_refill_requests_one_pending_per_prescription", unique: true, where: "((status)::text = 'pending'::text)"
  end

  add_foreign_key "clinicians", "clinics"
  add_foreign_key "patients", "clinics"
  add_foreign_key "prescriptions", "patients"
  add_foreign_key "refill_requests", "clinicians", column: "decided_by_id"
  add_foreign_key "refill_requests", "prescriptions"
end
