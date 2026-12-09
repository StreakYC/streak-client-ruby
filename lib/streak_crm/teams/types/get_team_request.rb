# frozen_string_literal: true

module Streak_crm
  module Teams
    module Types
      class GetTeamRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"
      end
    end
  end
end
