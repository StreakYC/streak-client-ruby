# frozen_string_literal: true

module Streak_crm
  module Teams
    module Types
      class TeamCreateBody < Internal::Types::Model
        field :name, -> { String }, optional: false, nullable: false

        field :members, -> { Internal::Types::Array[Streak_crm::Types::TeamMemberCreate] }, optional: false, nullable: false
      end
    end
  end
end
