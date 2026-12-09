# frozen_string_literal: true

module StreakCRM
  module Tasks
    module Types
      class DeleteTaskRequest < Internal::Types::Model
        field :task_key, -> { String }, optional: false, nullable: false, api_name: "taskKey"
      end
    end
  end
end
