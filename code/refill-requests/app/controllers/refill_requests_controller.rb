class RefillRequestsController < ApplicationController
  def create
    prescription = Prescription.find(params[:prescription_id])
    refill_request = prescription.refill_requests.build

    if refill_request.save
      render json: serialize(refill_request), status: :created
    else
      render_error :conflict, code: "duplicate_pending_request",
                              message: refill_request.errors.full_messages.to_sentence
    end
  end

  def show
    render json: serialize(RefillRequest.find(params[:id]))
  end

  private

  def serialize(refill_request)
    refill_request.as_json(only: %i[id prescription_id status created_at])
  end
end
