# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module EmailSharing
      extend Streak_crm::Internal::Types::Enum

      NONE = "None"
      EXISTENCE = "Existence"
    end
  end
end
