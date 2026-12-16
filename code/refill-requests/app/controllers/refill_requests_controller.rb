class RefillRequestsController < ApplicationController
  def create
    prescription = Prescription.find(params[:prescription_id])
    refill_request = prescription.refill_requests.create!

    render json: serialize(refill_request), status: :created
  end

  def show
    render json: serialize(RefillRequest.find(params[:id]))
  end

  private

  def serialize(refill_request)
    refill_request.as_json(only: %i[id prescription_id status created_at])
  end
end
