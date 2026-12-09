# frozen_string_literal: true

module StreakCRM
  module Snippets
    module Types
      class DeleteSnippetRequest < Internal::Types::Model
        field :snippet_key, -> { String }, optional: false, nullable: false, api_name: "snippetKey"
      end
    end
  end
end
