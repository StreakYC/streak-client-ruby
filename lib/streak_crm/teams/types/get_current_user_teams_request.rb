# frozen_string_literal: true

module Streak_crm
  module Teams
    module Types
      class GetCurrentUserTeamsRequest < Internal::Types::Model
        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
