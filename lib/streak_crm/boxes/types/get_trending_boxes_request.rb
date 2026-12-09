# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class GetTrendingBoxesRequest < Internal::Types::Model
        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
