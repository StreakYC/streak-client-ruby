# frozen_string_literal: true

module StreakCRM
  module Internal
    module Types
      module Unknown
        include StreakCRM::Internal::Types::Type

        def coerce(value)
          value
        end
      end
    end
  end
end
