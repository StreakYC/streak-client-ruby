# frozen_string_literal: true

module Streak_crm
  module Types
    class SearchRequest < Internal::Types::Model
      field :name, -> { String }, optional: true, nullable: true

      field :page, -> { Integer }, optional: true, nullable: false

      field :pipeline_key, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "pipelineKey"

      field :query, -> { String }, optional: true, nullable: true

      field :stage_key, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "stageKey"

      field :team_key, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "teamKey"
    end
  end
end
