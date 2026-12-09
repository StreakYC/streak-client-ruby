# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Box result returned by the v1 search endpoint.
    class SearchBoxResult < Internal::Types::Model
      field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

      field :name, -> { String }, optional: true, nullable: true

      field :last_updated_timestamp, -> { Integer }, optional: false, nullable: false, api_name: "lastUpdatedTimestamp"

      field :assigned_to_keys, -> { Internal::Types::Array[String] }, optional: true, nullable: true, api_name: "assignedToKeys"

      field :stage_key, -> { String }, optional: true, nullable: true, api_name: "stageKey"

      field :pipeline_key, -> { String }, optional: true, nullable: true, api_name: "pipelineKey"
    end
  end
end
