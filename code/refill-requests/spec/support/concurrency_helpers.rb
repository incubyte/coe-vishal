# Helpers for specs that send two HTTP requests at the same moment.
#
# Specs using them must turn transactional tests off, so each thread's
# database connection sees the other's commits, and clean up themselves.
module ConcurrencyHelpers
  # Makes a race deterministic: every call to +method_name+ on any instance
  # of +klass+ waits until two calls have arrived, then both continue.
  def pause_until_both_arrive(klass, method_name)
    barrier = Concurrent::CyclicBarrier.new(2)

    allow_any_instance_of(klass).to receive(method_name).and_wrap_original do |original, *args, &block|
      barrier.wait(5) or raise "the second call to #{klass}##{method_name} never arrived"
      original.call(*args, &block)
    end
  end

  # Sends the same POST from two threads, each with its own session and
  # database connection, and returns both response statuses.
  def post_from_two_threads_at_once(path, params: {})
    Array.new(2) {
      Thread.new do
        session = ActionDispatch::Integration::Session.new(Rails.application)
        session.post(path, params:, as: :json)
        session.response.status
      end
    }.map(&:value)
  end
end

RSpec.configure do |config|
  config.include ConcurrencyHelpers, type: :request
end
