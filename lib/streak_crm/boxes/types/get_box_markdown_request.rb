# frozen_string_literal: true

module Streak_crm
  module Boxes
    module Types
      class GetBoxMarkdownRequest < Internal::Types::Model
        field :box_key, -> { String }, optional: false, nullable: false, api_name: "boxKey"

        field :max_tokens, -> { Integer }, optional: true, nullable: true, api_name: "maxTokens"
      end
    end
  end
end
