# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module SnippetType
      extend Streak_crm::Internal::Types::Enum

      HTML = "HTML"
      TEXT = "TEXT"
    end
  end
end
