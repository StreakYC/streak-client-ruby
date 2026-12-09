# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Suggested action inferred from task text.
    class TaskAction < Internal::Types::Model
      field :type, -> { Streak_crm::Types::ActionType }, optional: false, nullable: false

      field :value, -> { String }, optional: false, nullable: false

      field :contact, -> { Streak_crm::Types::Contact }, optional: false, nullable: false
    end
  end
end
