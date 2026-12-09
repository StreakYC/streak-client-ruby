# frozen_string_literal: true

module StreakCRM
  module Boxes
    module Types
      class ListBoxFieldsRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"
      end
    end
  end
end
