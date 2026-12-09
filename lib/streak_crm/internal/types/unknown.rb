# frozen_string_literal: true

module Streak_crm
  module Internal
    module Types
      module Unknown
        include Streak_crm::Internal::Types::Type

        def coerce(value)
          value
        end
      end
    end
  end
end
