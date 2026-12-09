# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    module NotificationChannel
      extend StreakCRM::Internal::Types::Enum

      EMAIL = "email"
      DESKTOP_NOTIFICATION = "desktopNotification"
    end
  end
end
