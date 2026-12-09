# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class OperationResponse < Internal::Types::Model
      field :success, -> { Internal::Types::Boolean }, optional: true, nullable: false

      field :message, -> { String }, optional: true, nullable: true
    end
  end
end
