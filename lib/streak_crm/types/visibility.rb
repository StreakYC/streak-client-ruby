# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module Visibility
      extend Streak_crm::Internal::Types::Enum

      NONE = "NONE"
      EXISTENCE = "EXISTENCE"
      METADATA = "METADATA"
      FULL = "FULL"
      REPLY_TO = "REPLY_TO"
      BLACKLIST = "BLACKLIST"
    end
  end
end
