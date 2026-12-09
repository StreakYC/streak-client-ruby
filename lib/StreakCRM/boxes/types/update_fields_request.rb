# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class UpdateFieldsRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :override_validator, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "overrideValidator"

        field :body, -> { Internal::Types::Array[StreakCRM::Types::BoxFieldBatchUpdateBody] }, optional: false, nullable: false
      end
    end
  end
end
