# frozen_string_literal: true

module Streak_crm
  module Comments
    module Types
      class GetCommentsRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"
      end
    end
  end
end
