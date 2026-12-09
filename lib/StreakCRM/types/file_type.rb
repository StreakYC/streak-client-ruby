# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module FileType
      extend StreakCRM::Internal::Types::Enum

      FILE = "FILE"
      DRIVE = "DRIVE"
      GMAIL_API = "GMAIL_API"
    end
  end
end
