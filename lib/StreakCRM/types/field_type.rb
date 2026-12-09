# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module FieldType
      extend StreakCRM::Internal::Types::Enum

      TEXT_INPUT = "TEXT_INPUT"
      DROPDOWN = "DROPDOWN"
      CHECKBOX = "CHECKBOX"
      DATE = "DATE"
      PERSON = "PERSON"
      FORMULA = "FORMULA"
      TAG = "TAG"
      TEAM_CONTACT = "TEAM_CONTACT"
      TEAM_ORGANIZATION = "TEAM_ORGANIZATION"
    end
  end
end
