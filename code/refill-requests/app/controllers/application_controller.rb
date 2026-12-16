class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound do |error|
    render_error :not_found, code: "not_found", message: "#{error.model} not found"
  end

  private

  # Every error response has the same shape:
  #   { "error": { "code": "machine_readable", "message": "For people" } }
  def render_error(status, code:, message:)
    render json: { error: { code:, message: } }, status:
  end
end
