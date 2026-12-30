# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Session count for one calendar day.
    class AgentDailySessionCount < Internal::Types::Model
      field :date, -> { String }, optional: false, nullable: false

      field :count, -> { Integer }, optional: false, nullable: false
    end
  end
end
