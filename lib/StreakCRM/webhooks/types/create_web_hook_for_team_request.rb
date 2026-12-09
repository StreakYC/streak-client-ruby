# frozen_string_literal: true

module StreakCRM
  module Webhooks
    module Types
      class CreateWebHookForTeamRequest < Internal::Types::Model
        field :team_key, -> { String }, optional: false, nullable: false, api_name: "teamKey"

        field :body, -> { StreakCRM::Types::WebHookCreateBody }, optional: false, nullable: false
      end
    end
  end
end
