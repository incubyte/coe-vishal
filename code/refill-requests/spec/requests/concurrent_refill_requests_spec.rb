require "rails_helper"

# Two HTTP requests on two threads, each with its own database connection.
# Transactional tests are off so each thread sees the other's commits; the
# after hook cleans up instead.
RSpec.describe "Concurrent refill requests", type: :request do
  self.use_transactional_tests = false

  let(:clinic) { Clinic.create!(name: "Riverside Clinic") }
  let(:patient) { clinic.patients.create!(name: "Asha Rao") }
  let(:prescription) { patient.prescriptions.create!(medication: "Atorvastatin 20mg", refills_remaining: 2) }

  after do
    [ RefillRequest, Prescription, Patient, Clinician, Clinic ].each(&:delete_all)
  end

  # Makes the race deterministic: every refill request waits here after it
  # passes validation and before it is inserted, until both have arrived.
  def pause_after_validation_until_both_arrive
    barrier = Concurrent::CyclicBarrier.new(2)

    allow_any_instance_of(RefillRequest).to receive(:_run_create_callbacks).and_wrap_original do |original, *args, &block|
      barrier.wait(5) or raise "the second request never reached the barrier"
      original.call(*args, &block)
    end
  end

  def post_from_two_threads_at_once(path)
    Array.new(2) {
      Thread.new do
        session = ActionDispatch::Integration::Session.new(Rails.application)
        session.post(path, as: :json)
        session.response.status
      end
    }.map(&:value)
  end

  it "creates exactly one pending request when two arrive at the same moment" do
    path = "/prescriptions/#{prescription.id}/refill_requests"
    pause_after_validation_until_both_arrive

    statuses = post_from_two_threads_at_once(path)

    expect(statuses).to contain_exactly(201, 409)
    expect(prescription.refill_requests.pending.count).to eq(1)
  end
end
