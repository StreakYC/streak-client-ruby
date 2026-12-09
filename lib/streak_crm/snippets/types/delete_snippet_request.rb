# frozen_string_literal: true

module Streak_crm
  module Snippets
    module Types
      class DeleteSnippetRequest < Internal::Types::Model
        field :snippet_key, -> { String }, optional: false, nullable: false, api_name: "snippetKey"
      end
    end
  end
end
