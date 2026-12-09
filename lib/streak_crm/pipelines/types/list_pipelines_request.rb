# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Types
      class ListPipelinesRequest < Internal::Types::Model
        field :sort_by, -> { String }, optional: true, nullable: true, api_name: "sortBy"

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
