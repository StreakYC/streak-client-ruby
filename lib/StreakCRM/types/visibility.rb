# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module Visibility
      extend StreakCRM::Internal::Types::Enum

      NONE = "NONE"
      EXISTENCE = "EXISTENCE"
      METADATA = "METADATA"
      FULL = "FULL"
      REPLY_TO = "REPLY_TO"
      BLACKLIST = "BLACKLIST"
    end
  end
end
