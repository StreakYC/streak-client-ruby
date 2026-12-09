# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module ValidationErrorType
      extend StreakCRM::Internal::Types::Enum

      DENY_EDIT = "DENY_EDIT"
      FIELD_SET = "FIELD_SET"
      FIELD_NOT_SET = "FIELD_NOT_SET"
      FORMULA_ERROR = "FORMULA_ERROR"
      FORMULA = "FORMULA"
    end
  end
end
