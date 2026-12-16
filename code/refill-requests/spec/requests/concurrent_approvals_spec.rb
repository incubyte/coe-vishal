require "rails_helper"

RSpec.describe "Concurrent approvals", type: :request do
  self.use_transactional_tests = false

  let(:clinic) { Clinic.create!(name: "Riverside Clinic") }
  let(:clinician) { clinic.clinicians.create!(name: "Dr. Mehta") }
  let(:patient) { clinic.patients.create!(name: "Asha Rao") }
  let(:prescription) { patient.prescriptions.create!(medication: "Atorvastatin 20mg", refills_remaining: 2) }
  let(:refill_request) { prescription.refill_requests.create! }

  after do
    [ RefillRequest, Prescription, Patient, Clinician, Clinic ].each(&:delete_all)
  end

  it "approves once and uses one refill when two approvals arrive at the same moment" do
    path = "/refill_requests/#{refill_request.id}/approval"
    # Both approvals have loaded the pending request, then wait here.
    pause_until_both_arrive(RefillRequest, :approve!)

    statuses = post_from_two_threads_at_once(path, params: { clinician_id: clinician.id })

    expect(statuses).to contain_exactly(200, 409)
    expect(prescription.reload.refills_remaining).to eq(1)
  end
end
