# frozen_string_literal: true

module Streak_crm
  module Webhooks
    module Types
      class CreateWebHookForTeamRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :body, -> { Streak_crm::Types::WebHookCreateBody }, optional: false, nullable: false
      end
    end
  end
end
