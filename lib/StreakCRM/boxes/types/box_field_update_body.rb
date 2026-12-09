# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class BoxFieldUpdateBody < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :field_key, -> { String }, optional: false, nullable: false, api_name: "fieldKey"

        field :override_validator, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "overrideValidator"

        field :value, -> { StreakCRM::Boxes::Types::BoxFieldUpdateBodyValue }, optional: true, nullable: true
      end
    end
  end
end
