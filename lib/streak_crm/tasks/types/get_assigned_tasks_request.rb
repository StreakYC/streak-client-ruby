# frozen_string_literal: true

module Streak_crm
  module Tasks
    module Types
      class GetAssignedTasksRequest < Internal::Types::Model
        field :direction, -> { String }, optional: true, nullable: true

        field :include_completed, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "includeCompleted"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

        field :sort_order, -> { String }, optional: true, nullable: true, api_name: "sortOrder"

        field :user_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "userKeys"
      end
    end
  end
end
