# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelinePermissionSet < Internal::Types::Model
      field :permissions, -> { Internal::Types::Array[Streak_crm::Types::PipelinePermission] }, optional: false, nullable: false

      field :user_assignable, -> { Internal::Types::Boolean }, optional: false, nullable: false, api_name: "userAssignable"
    end
  end
end
