# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A formula field and its most recent calculation result.
    class BoxFormulaField < Internal::Types::Model
      field :calculation_value, -> { Object }, optional: true, nullable: false, api_name: "calculationValue"

      field :error_details, -> { String }, optional: true, nullable: true, api_name: "errorDetails"

      field :calculation_value_type, -> { String }, optional: true, nullable: true, api_name: "calculationValueType"

      field :formula, -> { String }, optional: true, nullable: true

      field :creation_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "creationTimestamp"

      field :last_updated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastUpdatedTimestamp"

      field :last_calculated_timestamp, -> { Integer }, optional: true, nullable: true, api_name: "lastCalculatedTimestamp"

      field :calculation_status, -> { Streak_crm::Types::CalculationStatus }, optional: false, nullable: false, api_name: "calculationStatus"
    end
  end
end
