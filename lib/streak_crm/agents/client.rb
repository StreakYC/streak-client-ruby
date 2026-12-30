# frozen_string_literal: true

module Streak_crm
  module Agents
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists the agent's sessions a page at a time. Pass the returned nextCursor or previousCursor as cursor to get the
      # next or previous page with the same direction and trigger kinds. A cursor can't be combined with start,
      # direction, or triggerKinds.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :agent_user_key
      # @option params [Streak_crm::Agents::Types::GetAgentSessionsRequestDirection, nil] :direction
      # @option params [Integer, nil] :start
      # @option params [String, nil] :trigger_kinds
      # @option params [String, nil] :cursor
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.agents.get_agent_sessions(
      #     agent_user_key: "agentUserKey",
      #     start: 1646870400000
      #   )
      #
      # @return [Streak_crm::Types::AgentSessionList]
      def get_agent_sessions(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["start"] = params[:start] if params.key?(:start)
        query_params["triggerKinds"] = params[:trigger_kinds] if params.key?(:trigger_kinds)
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/agents/#{URI.encode_uri_component(params[:agent_user_key].to_s)}/sessions",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::AgentSessionList.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns the session summary, changes, invocation inputs and transcript. Requires read access to the agent and
      # every box referenced by its invocations.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :session_id
      #
      # @example
      #   client.agents.get_session(session_id: "sessionId")
      #
      # @return [Streak_crm::Types::AgentSessionDetail]
      def get_session(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/sessions/#{URI.encode_uri_component(params[:session_id].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::AgentSessionDetail.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns each agent's assigned box count, session counts for the past seven days and latest session start across
      # all time.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :team_key
      #
      # @example
      #   client.agents.get_team_agent_stats(team_key: "teamKey")
      #
      # @return [Streak_crm::Types::AgentStatsResponse]
      def get_team_agent_stats(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/teams/#{URI.encode_uri_component(params[:team_key].to_s)}/agents/stats",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::AgentStatsResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
