# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # An email thread participant.
    class ThreadParticipant < Internal::Types::Model
      field :sent_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "sentTimestamp"

      field :role, -> { String }, optional: true, nullable: true

      field :email_address, -> { String }, optional: true, nullable: true, api_name: "emailAddress"

      field :name, -> { String }, optional: true, nullable: true
    end
  end
end
