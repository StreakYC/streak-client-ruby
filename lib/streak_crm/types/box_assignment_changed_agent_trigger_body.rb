# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Runs when the agent is assigned to or unassigned from a box.
    class BoxAssignmentChangedAgentTriggerBody < Internal::Types::Model
      field :id, -> { String }, optional: true, nullable: true
    end
  end
end
