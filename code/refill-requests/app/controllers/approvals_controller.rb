class ApprovalsController < ApplicationController
  rescue_from RefillRequest::NotPending do |error|
    render_error :conflict, code: "not_pending", message: error.message
  end

  rescue_from RefillRequest::NoRefillsRemaining do |error|
    render_error :unprocessable_content, code: "no_refills_remaining", message: error.message
  end

  rescue_from ActionController::ParameterMissing do |error|
    render_error :bad_request, code: "invalid_parameter", message: error.message
  end

  def create
    refill_request = RefillRequest.find(params[:refill_request_id])
    clinician = Clinician.find(params.expect(:clinician_id))

    refill_request.approve!(clinician)

    render json: refill_request
  end
end
