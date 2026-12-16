require "rails_helper"

RSpec.describe "Refill requests", type: :request do
  describe "POST /prescriptions/:prescription_id/refill_requests" do
    it "creates a pending refill request" do
      post "/prescriptions/1/refill_requests", as: :json

      expect(response).to have_http_status(:created)
      expect(response.parsed_body).to include("status" => "pending")
    end
  end
end
