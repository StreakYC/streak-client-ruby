# frozen_string_literal: true

module Streak_crm
  module Snippets
    module Types
      class ListSnippetsRequest < Internal::Types::Model
        field :query, -> { String }, optional: true, nullable: true

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
