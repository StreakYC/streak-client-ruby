# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # Suggested action inferred from task text.
    class TaskAction < Internal::Types::Model
      field :type, -> { StreakCRM::Types::ActionType }, optional: false, nullable: false

      field :value, -> { String }, optional: false, nullable: false

      field :contact, -> { StreakCRM::Types::Contact }, optional: false, nullable: false
    end
  end
end
