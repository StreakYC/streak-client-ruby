# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # A page of Pipeline(s), with an optional continuation cursor.
    class PipelineListResponseWithPaging < Internal::Types::Model
      field :has_next_page, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "hasNextPage"

      field :results, -> { Internal::Types::Array[Streak_crm::Types::Pipeline] }, optional: false, nullable: false

      field :cursor, -> { String }, optional: true, nullable: true
    end
  end
end
