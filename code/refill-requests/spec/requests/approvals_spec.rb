require "rails_helper"

RSpec.describe "Approvals", type: :request do
  let(:clinic) { Clinic.create!(name: "Riverside Clinic") }
  let(:clinician) { clinic.clinicians.create!(name: "Dr. Mehta") }
  let(:patient) { clinic.patients.create!(name: "Asha Rao") }
  let(:prescription) { patient.prescriptions.create!(medication: "Atorvastatin 20mg", refills_remaining: 2) }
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

    it "answers 409 when the request is no longer pending" do
      refill_request.approve!(clinician)

      expect {
        post "/refill_requests/#{refill_request.id}/approval",
             params: { clinician_id: clinician.id }, as: :json
      }.not_to change { refill_request.reload.decided_at }

      expect(response).to have_http_status(:conflict)
      expect(response.parsed_body.dig("error", "code")).to eq("not_pending")
    end

    it "uses up one of the prescription's remaining refills" do
      expect {
        post "/refill_requests/#{refill_request.id}/approval",
             params: { clinician_id: clinician.id }, as: :json
      }.to change { prescription.reload.refills_remaining }.from(2).to(1)
    end

    it "answers 422 and leaves the request pending when no refills remain" do
      refill_request
      prescription.update!(refills_remaining: 0)

      post "/refill_requests/#{refill_request.id}/approval",
           params: { clinician_id: clinician.id }, as: :json

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.parsed_body.dig("error", "code")).to eq("no_refills_remaining")
      expect(refill_request.reload).to be_pending
      expect(prescription.reload.refills_remaining).to eq(0)
    end
  end
end
