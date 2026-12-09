# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module AutoboxType
      extend Streak_crm::Internal::Types::Enum

      CONTACT = "CONTACT"
      ORG = "ORG"
    end
  end
end
