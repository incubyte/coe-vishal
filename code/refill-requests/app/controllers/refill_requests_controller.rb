class RefillRequestsController < ApplicationController
  def create
    prescription = Prescription.find(params[:prescription_id])
    refill_request = prescription.refill_requests.build

    if refill_request.save
      render json: refill_request, status: :created
    else
      render_error :conflict, code: "duplicate_pending_request",
                              message: refill_request.errors.full_messages.to_sentence
    end
  end

  def show
    render json: RefillRequest.find(params[:id])
  end
end
