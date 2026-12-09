# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    # A page of Pipeline(s), with an optional continuation cursor.
    class PipelineListResponseWithPaging < Internal::Types::Model
      field :has_next_page, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "hasNextPage"

      field :results, -> { Internal::Types::Array[StreakCRM::Types::Pipeline] }, optional: false, nullable: false

      field :cursor, -> { String }, optional: true, nullable: true
    end
  end
end
