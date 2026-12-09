# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    class PipelineFieldCreate < Internal::Types::Model
      field :name, -> { String }, optional: false, nullable: false

      field :type, -> { Streak_crm::Types::FieldType }, optional: false, nullable: false

      field :default_value, -> { String }, optional: true, nullable: true, api_name: "defaultValue"
    end
  end
end
