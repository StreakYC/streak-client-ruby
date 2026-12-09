# frozen_string_literal: true

module Streak_crm
  module Webhooks
    module Types
      class GetWebHooksForTeamRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
