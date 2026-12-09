# frozen_string_literal: true

require_relative "../../streak_crm"

module Streak_crm
  module Types
    # Time a box has spent in a pipeline stage.
    class BoxStageHistoryEntry < Internal::Types::Model
      field :stage_key, -> { String }, optional: true, nullable: true, api_name: "stageKey"

      field :last_entry_to_stage_ts, -> { Integer }, optional: true, nullable: true, api_name: "lastEntryToStageTs"

      field :time_in_stage_ms, -> { Integer }, optional: false, nullable: false, api_name: "timeInStageMs"
    end
  end
end
