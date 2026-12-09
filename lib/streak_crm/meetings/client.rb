# frozen_string_literal: true

module Streak_crm
  module Meetings
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists meetings and call logs on a box
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :page
      #
      # @example
      #   client.meetings.get_meetings(box_key: "boxKey")
      #
      # @return [Streak_crm::Types::MeetingListResponseWithPaging]
      def get_meetings(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/meetings",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::MeetingListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a meeting or call log on a box
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Meetings::Types::MeetingCreateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.meetings.create_meeting(
      #     box_key: "boxKey",
      #     meeting_type: "CALL_LOG",
      #     start_timestamp: 1646870400000
      #   )
      #
      # @return [Streak_crm::Types::Meeting]
      def create_meeting(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Meetings::Types::MeetingCreateBody.new(params).to_h
        non_body_param_names = %w[boxKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/meetings",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Meeting.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a meeting or call log by key
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :meeting_key
      #
      # @example
      #   client.meetings.get_meeting(meeting_key: "meetingKey")
      #
      # @return [Streak_crm::Types::Meeting]
      def get_meeting(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/meetings/#{URI.encode_uri_component(params[:meeting_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Meeting.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates a meeting or call log by key
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Meetings::Types::MeetingUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :meeting_key
      #
      # @example
      #   client.meetings.update_meeting(meeting_key: "meetingKey")
      #
      # @return [Streak_crm::Types::Meeting]
      def update_meeting(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Meetings::Types::MeetingUpdateBody.new(params).to_h
        non_body_param_names = %w[meetingKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/meetings/#{URI.encode_uri_component(params[:meeting_key].to_s)}",
          body: body,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Meeting.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a meeting or call log by key
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :meeting_key
      #
      # @example
      #   client.meetings.delete_meeting(meeting_key: "meetingKey")
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_meeting(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/meetings/#{URI.encode_uri_component(params[:meeting_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::OperationResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
