# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module FieldType
      extend Streak_crm::Internal::Types::Enum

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
