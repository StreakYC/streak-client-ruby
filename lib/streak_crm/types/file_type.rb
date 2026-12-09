# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module FileType
      extend Streak_crm::Internal::Types::Enum

      FILE = "FILE"
      DRIVE = "DRIVE"
      GMAIL_API = "GMAIL_API"
    end
  end
end
