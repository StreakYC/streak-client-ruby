# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A webhook subscription for one pipeline or team.
    class WebHookCreateBody < Internal::Types::Model
      field :event, -> { Streak_crm::Types::WebHookEvent }, optional: false, nullable: false

      field :target_url, -> { String }, optional: false, nullable: false, api_name: "targetUrl"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"

      field :team_key, -> { String }, optional: true, nullable: true, api_name: "teamKey"

      field :token, -> { String }, optional: true, nullable: true
    end
  end
end
