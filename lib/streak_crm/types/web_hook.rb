# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A subscription that delivers pipeline or team events to a URL.
    class WebHook < Internal::Types::Model
      field :key, -> { String }, optional: false, nullable: false

      field :event, -> { Streak_crm::Types::WebHookEvent }, optional: false, nullable: false

      field :target_url, -> { String }, optional: false, nullable: false, api_name: "targetUrl"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

      field :team_key, -> { String }, optional: true, nullable: true, api_name: "teamKey"

      field :user_key, -> { String }, optional: false, nullable: false, api_name: "userKey"

      field :token, -> { String }, optional: true, nullable: true

      field :creation_date, -> { Integer }, optional: true, nullable: true, api_name: "creationDate"

      field :last_saved_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastSavedTimestamp"
    end
  end
end
