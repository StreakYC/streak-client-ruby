# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module UserType
      extend Streak_crm::Internal::Types::Enum

      HUMAN = "HUMAN"
      AGENT = "AGENT"
    end
  end
end
