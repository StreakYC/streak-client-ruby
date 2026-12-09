# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # AI autofill progress for one box field.
    class BoxAutofillStatus < Internal::Types::Model
      field :status, -> { String }, optional: true, nullable: true

      field :failure_message, -> { String }, optional: true, nullable: true, api_name: "failureMessage"

      field :was_populated, -> { Internal::Types::Boolean }, optional: true, nullable: true, api_name: "wasPopulated"
    end
  end
end
