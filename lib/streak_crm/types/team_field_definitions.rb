# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    module TeamFieldDefinitions
      # TeamFieldDefinitions is an alias for Hash

      # @option str [String]
      #
      # @return [untyped]
      def self.load(str)
        ::JSON.parse(str)
      end

      # @option value [untyped]
      #
      # @return [String]
      def self.dump(value)
        ::JSON.generate(value)
      end
    end
  end
end
