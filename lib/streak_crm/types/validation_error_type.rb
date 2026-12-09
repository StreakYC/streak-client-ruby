# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module ValidationErrorType
      extend Streak_crm::Internal::Types::Enum

      DENY_EDIT = "DENY_EDIT"
      FIELD_SET = "FIELD_SET"
      FIELD_NOT_SET = "FIELD_NOT_SET"
      FORMULA_ERROR = "FORMULA_ERROR"
      FORMULA = "FORMULA"
    end
  end
end
