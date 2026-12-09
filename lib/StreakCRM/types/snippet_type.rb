# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module SnippetType
      extend StreakCRM::Internal::Types::Enum

      HTML = "HTML"
      TEXT = "TEXT"
    end
  end
end
