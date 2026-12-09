# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A box validation rule that was not satisfied.
    class BoxViolation < Internal::Types::Model
      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

      field :box_validator_key, -> { String }, optional: false, nullable: false, api_name: "boxValidatorKey"

      field :type, -> { Streak_crm::Types::ValidationErrorType }, optional: false, nullable: false

      field :invalidation_type, -> { Streak_crm::Types::InvalidationType }, optional: false, nullable: false, api_name: "invalidationType"

      field :error_message, -> { String }, optional: true, nullable: true, api_name: "errorMessage"

      field :field_key, -> { String }, optional: true, nullable: true, api_name: "fieldKey"

      field :error, -> { Object }, optional: true, nullable: false
    end
  end
end
