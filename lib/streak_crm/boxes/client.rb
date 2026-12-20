# frozen_string_literal: true

module Streak_crm
  module Boxes
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Returns a box by key, including its custom fields, linked records and activity statistics.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.boxes.get_box(box_key: "boxKey")
      #
      # @return [Streak_crm::Types::Box]
      def get_box(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Box.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Applies the supplied properties to a box. Omitted or null properties leave values unchanged.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Boxes::Types::BoxUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [Boolean, nil] :override_validator
      #
      # @example
      #   client.boxes.update_box(box_key: "boxKey")
      #
      # @return [Streak_crm::Types::Box]
      def update_box(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Boxes::Types::BoxUpdateBody.new(params).to_h
        non_body_param_names = %w[boxKey overrideValidator]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["overrideValidator"] = params[:override_validator] if params.key?(:override_validator)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}",
          query: query_params,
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Box.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a box and all of its contents. Leaves linked boxes, contacts and orgs untouched.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.boxes.delete_box(box_key: "boxKey")
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_box(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}",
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

      # Returns the box's custom field values in pipeline field order. Unset values are omitted.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.boxes.list_box_fields(box_key: "boxKey")
      #
      # @return [Array[Streak_crm::Types::BoxField]]
      def list_box_fields(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/fields",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Streak_crm::Internal::Types::Utils.coerce(Internal::Types::Array[Streak_crm::Types::BoxField], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Sets the supplied custom fields. Null or omitted values clear fields. Date values in this legacy response are
      # epoch-millisecond strings.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [Boolean, nil] :override_validator
      #
      # @example
      #   client.boxes.update_fields(
      #     box_key: "boxKey",
      #     body: [{
      #       key: "key"
      #     }]
      #   )
      #
      # @return [Array[Streak_crm::Types::BoxField]]
      def update_fields(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[override_validator]
        query_params = {}
        query_params["overrideValidator"] = params[:override_validator] if params.key?(:override_validator)
        params = params.except(*query_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/fields",
          query: query_params,
          body: params[:body]&.map { |item| Streak_crm::Types::BoxFieldBatchUpdateBody.new(item).to_h },
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          Streak_crm::Internal::Types::Utils.coerce(Internal::Types::Array[Streak_crm::Types::BoxField], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns one custom field value from a box. An unset value is omitted.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [String] :field_key
      #
      # @example
      #   client.boxes.get_box_field(
      #     box_key: "boxKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::BoxField]
      def get_box_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Sets a custom field value. Omit value or send null to clear the field.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Boxes::Types::BoxFieldUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [String] :field_key
      # @option params [Boolean, nil] :override_validator
      #
      # @example
      #   client.boxes.update_field(
      #     box_key: "boxKey",
      #     field_key: "fieldKey"
      #   )
      #
      # @return [Streak_crm::Types::BoxField]
      def update_field(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Boxes::Types::BoxFieldUpdateBody.new(params).to_h
        non_body_param_names = %w[boxKey fieldKey overrideValidator]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["overrideValidator"] = params[:override_validator] if params.key?(:override_validator)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/fields/#{URI.encode_uri_component(params[:field_key].to_s)}",
          query: query_params,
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxField.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns the box as one markdown document: an overview, its columns, contacts, organizations, linked boxes, tasks
      # and pipeline, followed by its timeline. Email attachments and files in the timeline carry a download link when
      # Streak can serve the file. Drive folders and forms never have one. A Drive link downloads Google Docs, Slides
      # and Drawings as PDF and Google Sheets as XLSX, and returns HTTP 413 for a file larger than 25 MB. Anyone with a
      # link can download the file without signing in, for 48 hours after this response. Every timestamp is ISO-8601
      # UTC. The document's structure is best-effort and may change; use the JSON endpoints for a stable contract.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [Integer, nil] :max_tokens
      #
      # @example
      #   client.boxes.get_box_markdown(box_key: "boxKey")
      #
      # @return [String]
      def get_box_markdown(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["maxTokens"] = params[:max_tokens] if params.key?(:max_tokens)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v1/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/md",
          query: query_params,
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        return response.body if code.between?(200, 299)

        error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
        raise error_class.new(response.body, code: code, headers: response.to_hash)
      end

      # Returns boxes recently viewed by the current user, most recently viewed first. Only accessible boxes are
      # returned, so permission filtering may reduce the number of results. Limits above 20 are clamped to 20.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.boxes.get_recent_boxes
      #
      # @return [Streak_crm::Types::BoxListResponse]
      def get_recent_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/boxes/recent",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxListResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns accessible boxes viewed by teammates in the last seven days, ordered by the number of distinct viewers.
      # The current user's views are excluded. Limits above 20 are clamped to 20.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.boxes.get_trending_boxes
      #
      # @return [Streak_crm::Types::TrendingBoxListResponse]
      def get_trending_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/boxes/trending",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TrendingBoxListResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns activity visible to the current user. Items are newest first by default. Replies and attachments are
      # grouped under their parent. Use nextPage alone to continue a page with the same filters and order.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      # @option params [Streak_crm::Boxes::Types::GetTimelineRequestDirection, nil] :direction
      # @option params [String, nil] :filters
      # @option params [String, nil] :next_page
      # @option params [Integer, nil] :limit
      #
      # @example
      #   client.boxes.get_timeline(box_key: "boxKey")
      #
      # @return [Streak_crm::Types::BoxTimeline]
      def get_timeline(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["filters"] = params[:filters] if params.key?(:filters)
        query_params["nextPage"] = params[:next_page] if params.key?(:next_page)
        query_params["limit"] = params[:limit] if params.key?(:limit)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/timeline",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxTimeline.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns accessible boxes linked to a contact. Pass the returned cursor to continue. hasNextPage indicates
      # whether a continuation cursor is available, even if permission filtering leaves the results empty.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :contact_key
      # @option params [String, nil] :cursor
      #
      # @example
      #   client.boxes.list_contact_boxes(contact_key: "contactKey")
      #
      # @return [Streak_crm::Types::BoxListResponseWithPaging]
      def list_contact_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/contacts/#{URI.encode_uri_component(params[:contact_key].to_s)}/boxes",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns accessible boxes linked to an organization. Pass the returned cursor to continue. hasNextPage indicates
      # whether a continuation cursor is available, even if permission filtering leaves the results empty.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :organization_key
      # @option params [String, nil] :cursor
      #
      # @example
      #   client.boxes.list_organization_boxes(organization_key: "organizationKey")
      #
      # @return [Streak_crm::Types::BoxListResponseWithPaging]
      def list_organization_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["cursor"] = params[:cursor] if params.key?(:cursor)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/organizations/#{URI.encode_uri_component(params[:organization_key].to_s)}/boxes",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns boxes the current user can read in a pipeline. Omit limit to return all matching boxes. Pagination is
      # applied before permission filtering.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [String, nil] :assigned_to_key
      # @option params [Streak_crm::Boxes::Types::ListBoxesRequestSortBy, nil] :sort_by
      # @option params [String, nil] :stage_key
      # @option params [Integer, nil] :limit
      # @option params [Integer, nil] :page
      #
      # @example
      #   client.boxes.list_boxes(pipeline_key: "pipelineKey")
      #
      # @return [Streak_crm::Types::BoxListResponseWithPaging]
      def list_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["assignedToKey"] = params[:assigned_to_key] if params.key?(:assigned_to_key)
        query_params["sortBy"] = params[:sort_by] if params.key?(:sort_by)
        query_params["stageKey"] = params[:stage_key] if params.key?(:stage_key)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/boxes",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a box in the specified pipeline
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Boxes::Types::BoxCreateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [Boolean, nil] :override_validator
      #
      # @example
      #   client.boxes.create_box(
      #     pipeline_key: "pipelineKey",
      #     name: "name"
      #   )
      #
      # @return [Streak_crm::Types::Box]
      def create_box(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Boxes::Types::BoxCreateBody.new(params).to_h
        non_body_param_names = %w[pipelineKey overrideValidator]
        body = request_data.except(*non_body_param_names)

        query_params = {}
        query_params["overrideValidator"] = params[:override_validator] if params.key?(:override_validator)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/boxes",
          query: query_params,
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Box.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes the supplied boxes and their related records. Duplicate keys and missing boxes are ignored.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.boxes.batch_delete_boxes(
      #     pipeline_key: "pipelineKey",
      #     body: ["string"]
      #   )
      #
      # @return [Streak_crm::Types::OperationResponse]
      def batch_delete_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/boxes/batch/delete",
          body: params[:body],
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

      # Returns boxes for the supplied keys. Missing or inaccessible boxes are omitted. All boxes must belong to the
      # pipeline in the URL
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      #
      # @example
      #   client.boxes.batch_get_boxes(
      #     pipeline_key: "pipelineKey",
      #     body: ["string"]
      #   )
      #
      # @return [Streak_crm::Types::BoxListResponse]
      def batch_get_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/boxes/batch/get",
          body: params[:body],
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxListResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates the supplied boxes in a pipeline. Every box must exist and be editable by the current user.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :pipeline_key
      # @option params [Boolean, nil] :override_validator
      #
      # @example
      #   client.boxes.batch_update_boxes(
      #     pipeline_key: "pipelineKey",
      #     body: [{
      #       boxKey: "boxKey"
      #     }]
      #   )
      #
      # @return [Streak_crm::Types::BoxListResponse]
      def batch_update_boxes(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_param_names = %i[override_validator]
        query_params = {}
        query_params["overrideValidator"] = params[:override_validator] if params.key?(:override_validator)
        params = params.except(*query_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/boxes/batch/update",
          query: query_params,
          body: params[:body]&.map { |item| Streak_crm::Types::BoxBatchUpdateBody.new(item).to_h },
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::BoxListResponse.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end
    end
  end
end
