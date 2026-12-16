require "rails_helper"

RSpec.describe "Refill requests", type: :request do
  let(:clinic) { Clinic.create!(name: "Riverside Clinic") }
  let(:patient) { clinic.patients.create!(name: "Asha Rao") }
  let(:prescription) { patient.prescriptions.create!(medication: "Atorvastatin 20mg", refills_remaining: 2) }

  describe "POST /prescriptions/:prescription_id/refill_requests" do
    it "creates a pending refill request" do
      post "/prescriptions/#{prescription.id}/refill_requests", as: :json

      expect(response).to have_http_status(:created)
      expect(response.parsed_body).to include("status" => "pending")
    end

    it "stores the request for the prescription so it can be read back" do
      post "/prescriptions/#{prescription.id}/refill_requests", as: :json
      created = response.parsed_body

      get "/refill_requests/#{created.fetch('id')}", as: :json

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to include(
        "id" => created.fetch("id"),
        "prescription_id" => prescription.id,
        "status" => "pending"
      )
    end

    it "answers 404 with an error code for an unknown prescription" do
      post "/prescriptions/0/refill_requests", as: :json

      expect(response).to have_http_status(:not_found)
      expect(response.parsed_body.dig("error", "code")).to eq("not_found")
      expect(RefillRequest.count).to eq(0)
    end

    it "rejects a second request while one is pending for the same prescription" do
      post "/prescriptions/#{prescription.id}/refill_requests", as: :json
      post "/prescriptions/#{prescription.id}/refill_requests", as: :json

      expect(response).to have_http_status(:conflict)
      expect(response.parsed_body.dig("error", "code")).to eq("duplicate_pending_request")
      expect(prescription.refill_requests.pending.count).to eq(1)
    end

    it "allows a new request once the previous one has been approved" do
      clinician = clinic.clinicians.create!(name: "Dr. Mehta")
      prescription.refill_requests.create!.approve!(clinician)

      post "/prescriptions/#{prescription.id}/refill_requests", as: :json

      expect(response).to have_http_status(:created)
      expect(response.parsed_body).to include("status" => "pending")
    end

    it "answers 422 when the prescription has no refills remaining" do
      prescription.update!(refills_remaining: 0)

      post "/prescriptions/#{prescription.id}/refill_requests", as: :json

      expect(response).to have_http_status(:unprocessable_content)
      expect(response.parsed_body.dig("error", "code")).to eq("no_refills_remaining")
      expect(prescription.refill_requests.count).to eq(0)
    end
  end
end
