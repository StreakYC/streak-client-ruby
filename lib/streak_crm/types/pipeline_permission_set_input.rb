# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelinePermissionSetInput < Internal::Types::Model
      field :permissions, -> { Internal::Types::Array[Streak_crm::Types::PipelinePermissionInput] }, optional: false, nullable: false

      field :user_assignable, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "userAssignable"
    end
  end
end
