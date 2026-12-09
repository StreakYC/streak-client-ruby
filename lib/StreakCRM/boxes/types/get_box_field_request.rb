# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class GetBoxFieldRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"
      end
    end
  end
end
