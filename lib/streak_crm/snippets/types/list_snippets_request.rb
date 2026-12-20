# frozen_string_literal: true

module Streak_crm
  module Snippets
    module Types
      class ListSnippetsRequest < Internal::Types::Model
        field :include_template, -> { Internal::Types::Boolean }, optional: true, nullable: false, api_name: "includeTemplate"

        field :query, -> { String }, optional: true, nullable: true

        field :limit, -> { Integer }, optional: true, nullable: false

        field :page, -> { Integer }, optional: true, nullable: false
      end
    end
  end
end
