# frozen_string_literal: true

require_relative "../../StreakCRM"

module StreakCRM
  module Types
    class PipelineFieldCreate < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { StreakCRM::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"
    end
  end
end
