class RefillRequestsController < ApplicationController
  def create
    render json: { status: "pending" }, status: :created
  end
end
