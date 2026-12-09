# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelinePermissionSetInput < Internal::Types::Model
      field :permissions, -> { Internal::Types::Array[StreakCRM::Types::PipelinePermissionInput] }, optional: false, nullable: false

      field :user_assignable, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "userAssignable"
    end
  end
end
