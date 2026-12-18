require "rails_helper"

RSpec.describe "Concurrent refill requests", type: :request do
  self.use_transactional_tests = false

  let(:clinic) { Clinic.create!(name: "Riverside Clinic") }
  let(:patient) { clinic.patients.create!(name: "Asha Rao") }
  let(:prescription) { patient.prescriptions.create!(medication: "Atorvastatin 20mg", refills_remaining: 2) }

  after do
    [ RefillRequest, Prescription, Patient, Clinician, Clinic ].each(&:delete_all)
  end

  it "creates exactly one pending request when two arrive at the same moment" do
    path = "/prescriptions/#{prescription.id}/refill_requests"
    # Both requests pass validation, then wait here before inserting.
    pause_until_both_arrive(RefillRequest, :_run_create_callbacks)

    statuses = post_from_two_threads_at_once(path)

    expect(statuses).to contain_exactly(201, 409)
    expect(prescription.refill_requests.pending.count).to eq(1)
  end
end
