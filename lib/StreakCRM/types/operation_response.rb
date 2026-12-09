# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class OperationResponse < Internal::Types::Model
      field :success, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: true
    end
  end
end
