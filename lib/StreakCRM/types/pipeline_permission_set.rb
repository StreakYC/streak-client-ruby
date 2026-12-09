# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelinePermissionSet < Internal::Types::Model
      field :permissions, -> { Internal::Types::Array[StreakCRM::Types::PipelinePermission] }, optional: false, nullable: false

      field :user_assignable, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "userAssignable"
    end
  end
end
