# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Email content with variables written as {{name}} or {{name|default}}. Values are left unfilled.
    class SnippetTemplate < Internal::Types::Model
      field :subject, -> { String }, optional: true, nullable: true

      field :body_html, -> { String }, optional: false, nullable: false, api_name: "bodyHtml"

      field :body_text, -> { String }, optional: false, nullable: false, api_name: "bodyText"

      field :variables, -> { Internal::Types::Array[String] }, optional: false, nullable: false
    end
  end
end
