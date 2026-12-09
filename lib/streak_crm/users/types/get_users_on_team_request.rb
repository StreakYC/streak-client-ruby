# frozen_string_literal: true

module Streak_crm
  module Users
    module Types
      class GetUsersOnTeamRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"
      end
    end
  end
end
