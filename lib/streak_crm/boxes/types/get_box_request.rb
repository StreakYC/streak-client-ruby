# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class GetBoxRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"
      end
    end
  end
end
