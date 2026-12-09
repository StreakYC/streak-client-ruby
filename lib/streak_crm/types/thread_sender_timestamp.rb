# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A sender and message send time.
    class ThreadSenderTimestamp < Internal::Types::Model
      field :email, -> { String }, optional: true, nullable: true

      field :send_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "sendTimestamp"
    end
  end
end
