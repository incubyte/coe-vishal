require "rails_helper"

RSpec.describe "Approvals", type: :request do
  let(:clinic) { Clinic.create!(name: "Riverside Clinic") }
  let(:clinician) { clinic.clinicians.create!(name: "Dr. Mehta") }
  let(:patient) { clinic.patients.create!(name: "Asha Rao") }
  let(:prescription) { patient.prescriptions.create!(medication: "Atorvastatin 20mg") }
  let(:refill_request) { prescription.refill_requests.create! }

  describe "POST /refill_requests/:refill_request_id/approval" do
    it "approves a pending request and records who approved it and when" do
      freeze_time do
        post "/refill_requests/#{refill_request.id}/approval",
             params: { clinician_id: clinician.id }, as: :json

        expect(response).to have_http_status(:ok)
        expect(response.parsed_body).to include(
          "id" => refill_request.id,
          "status" => "approved",
          "decided_by_id" => clinician.id,
          "decided_at" => Time.current.as_json
        )
      end
    end
  end
end
