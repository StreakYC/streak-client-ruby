# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class GetTrendingBoxesRequest < Internal::Types::Model
        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
