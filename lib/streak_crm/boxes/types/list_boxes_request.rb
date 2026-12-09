# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class ListBoxesRequest < Internal::Types::Model
        field :pipeline_key, -> { String }, optional: false, nullable: false, api_name: "pipelineKey"

        field :assigned_to_key, -> { String }, optional: true, nullable: true, api_name: "assignedToKey"

        field :sort_by, -> { Streak_crm::Boxes::Types::ListBoxesRequestSortBy }, optional: true, nullable: false, api_name: "sortBy"

        field :stage_key, -> { String }, optional: true, nullable: true, api_name: "stageKey"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
