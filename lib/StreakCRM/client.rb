# frozen_string_literal: true

module StreakCRM
  class Client
    # Searches visible boxes, contacts, and organizations by query, or visible boxes by exact name. Exactly one of query
    # or name must be provided.
    #
    # @param request_options [Hash]
    # @param params [Hash]
    # @option request_options [String] :base_url
    # @option request_options [Hash{String => Object}] :additional_headers
    # @option request_options [Hash{String => Object}] :additional_query_parameters
    # @option request_options [Hash{String => Object}] :additional_body_parameters
    # @option request_options [Integer] :timeout_in_seconds
    # @option params [String, nil] :name
    # @option params [Integer, nil] :page
    # @option params [Array[String], nil] :pipeline_key
    # @option params [String, nil] :query
    # @option params [Array[String], nil] :stage_key
    # @option params [Array[String], nil] :team_key
    #
    # @example
    #   client.search
    #
    # @return [StreakCRM::Types::SearchResponse]
    def search(request_options: {}, **params)
      params = StreakCRM::Internal::Types::Utils.normalize_keys(params)
      query_params = {}
      query_params["name"] = params[:name] if params.key?(:name)
      query_params["page"] = params[:page] if params.key?(:page)
      query_params["pipelineKey"] = params[:pipeline_key] if params.key?(:pipeline_key)
      query_params["query"] = params[:query] if params.key?(:query)
      query_params["stageKey"] = params[:stage_key] if params.key?(:stage_key)
      query_params["teamKey"] = params[:team_key] if params.key?(:team_key)

      request = StreakCRM::Internal::JSON::Request.new(
        base_url: request_options[:base_url],
        method: "GET",
        path: "v1/search",
        query: query_params,
        request_options: request_options
      )
      begin
        response = @client.send(request)
      rescue Net::HTTPRequestTimeout
        raise StreakCRM::Errors::TimeoutError
      end
      code = response.code.to_i
      if code.between?(200, 299)
        (response.body.to_s.empty? ? nil : StreakCRM::Types::SearchResponse.load(response.body))
      else
        error_class = StreakCRM::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code, headers: response.to_hash)
      end
    end

    # @param token [String]
    # @param base_url [String, nil]
    # @param max_retries [Integer]
    # @param timeout [Numeric]
    #
    # @return [void]
    def initialize(token:, base_url: nil, max_retries: 2, timeout: 60)
      @raw_client = StreakCRM::Internal::Http::RawClient.new(
        base_url: base_url || StreakCRM::Environment::DEFAULT,
        headers: {
          "User-Agent" => "streak_crm/0.1.0",
          "X-Fern-Language" => "Ruby",
          Authorization: "Bearer #{token}"
        },
        max_retries: max_retries,
        timeout: timeout
      )
    end

    # @return [StreakCRM::APIKeys::Client]
    def api_keys
      @api_keys ||= StreakCRM::APIKeys::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Boxes::Client]
    def boxes
      @boxes ||= StreakCRM::Boxes::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Pipelines::Client]
    def pipelines
      @pipelines ||= StreakCRM::Pipelines::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Users::Client]
    def users
      @users ||= StreakCRM::Users::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Comments::Client]
    def comments
      @comments ||= StreakCRM::Comments::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Meetings::Client]
    def meetings
      @meetings ||= StreakCRM::Meetings::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Tasks::Client]
    def tasks
      @tasks ||= StreakCRM::Tasks::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Contacts::Client]
    def contacts
      @contacts ||= StreakCRM::Contacts::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Organizations::Client]
    def organizations
      @organizations ||= StreakCRM::Organizations::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Snippets::Client]
    def snippets
      @snippets ||= StreakCRM::Snippets::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::PipelineStages::Client]
    def pipeline_stages
      @pipeline_stages ||= StreakCRM::PipelineStages::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Webhooks::Client]
    def webhooks
      @webhooks ||= StreakCRM::Webhooks::Client.new(client: @raw_client)
    end

    # @return [StreakCRM::Teams::Client]
    def teams
      @teams ||= StreakCRM::Teams::Client.new(client: @raw_client)
    end
  end
end
