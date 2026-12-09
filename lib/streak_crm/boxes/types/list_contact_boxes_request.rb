# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class ListContactBoxesRequest < Internal::Types::Model
        field :contact_key, -> { String }, optional: false, nullable: false, api_name: "contactKey"

        field :cursor, -> { String }, optional: true, nullable: true
      end
    end
  end
end
