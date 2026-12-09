# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class GetTimelineRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :direction, -> { Streak_crm::Boxes::Types::GetTimelineRequestDirection }, optional: true, nullable: false

        field :filters, -> { String }, optional: true, nullable: true

        field :next_page, -> { String }, optional: true, nullable: true, api_name: "nextPage"

        field :limit, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
