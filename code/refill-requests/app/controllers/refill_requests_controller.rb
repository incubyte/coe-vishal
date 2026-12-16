class RefillRequestsController < ApplicationController
  def create
    prescription = Prescription.find(params[:prescription_id])
    refill_request = prescription.refill_requests.build

    if refill_request.save
      render json: refill_request, status: :created
    else
      render_rejection(refill_request.errors)
    end
  rescue ActiveRecord::RecordNotUnique
    # Lost the race to a simultaneous request; the unique index refused it.
    render_duplicate_pending("Prescription already has a pending refill request")
  end

  def show
    render json: RefillRequest.find(params[:id])
  end

  private

  # Maps each validation failure to its own status and error code.
  def render_rejection(errors)
    if errors.of_kind?(:prescription_id, :taken)
      render_duplicate_pending(errors.full_messages_for(:prescription_id).to_sentence)
    elsif errors.of_kind?(:prescription, :no_refills_remaining)
      render_error :unprocessable_content, code: "no_refills_remaining",
                                           message: errors.full_messages_for(:prescription).to_sentence
    else
      render_error :unprocessable_content, code: "invalid", message: errors.full_messages.to_sentence
    end
  end

  def render_duplicate_pending(message)
    render_error :conflict, code: "duplicate_pending_request", message:
  end
end
