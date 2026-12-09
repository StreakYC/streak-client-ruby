# frozen_string_literal: true

module Streak_crm
  module Tasks
    class Client
      # @param client [Streak_crm::Internal::Http::RawClient]
      #
      # @return [void]
      def initialize(client:)
        @client = client
      end

      # Lists tasks on a box, ordered by creation date.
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
      #   client.tasks.get_tasks_for_box(box_key: "boxKey")
      #
      # @return [Streak_crm::Types::TaskListResponseWithPaging]
      def get_tasks_for_box(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["page"] = params[:page] if params.key?(:page)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/tasks",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TaskListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Creates a task on a box.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Tasks::Types::TaskCreateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :box_key
      #
      # @example
      #   client.tasks.create_task(
      #     box_key: "boxKey",
      #     text: "text"
      #   )
      #
      # @return [Streak_crm::Types::Task]
      def create_task(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Tasks::Types::TaskCreateBody.new(params).to_h
        non_body_param_names = %w[boxKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/boxes/#{URI.encode_uri_component(params[:box_key].to_s)}/tasks",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Task.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Lists tasks across all pipelines and boxes. By default, returns incomplete tasks assigned to the current user
      # before tomorrow in the user's timezone, which includes today's and overdue tasks. Use userKeys, pipelineKey,
      # includeCompleted, direction, limit, and sortOrder to page through other agenda slices.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String, nil] :direction
      # @option params [Boolean, nil] :include_completed
      # @option params [Integer, nil] :limit
      # @option params [String, nil] :pipeline_key
      # @option params [String, nil] :sort_order
      # @option params [Array[String], nil] :user_keys
      #
      # @example
      #   client.tasks.get_assigned_tasks
      #
      # @return [Streak_crm::Types::TaskListResponseWithPaging]
      def get_assigned_tasks(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        query_params = {}
        query_params["direction"] = params[:direction] if params.key?(:direction)
        query_params["includeCompleted"] = params[:include_completed] if params.key?(:include_completed)
        query_params["limit"] = params[:limit] if params.key?(:limit)
        query_params["pipelineKey"] = params[:pipeline_key] if params.key?(:pipeline_key)
        query_params["sortOrder"] = params[:sort_order] if params.key?(:sort_order)
        query_params["userKeys"] = params[:user_keys] if params.key?(:user_keys)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/tasks",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::TaskListResponseWithPaging.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Returns a single task by key.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_key
      #
      # @example
      #   client.tasks.get_task(task_key: "taskKey")
      #
      # @return [Streak_crm::Types::Task]
      def get_task(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "GET",
          path: "v2/tasks/#{URI.encode_uri_component(params[:task_key].to_s)}",
          request_options: request_options
        )
        begin
          response = @client.send(request)
        rescue Net::HTTPRequestTimeout
          raise Streak_crm::Errors::TimeoutError
        end
        code = response.code.to_i
        if code.between?(200, 299)
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Task.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Updates a task by key. Omitted body fields are left unchanged.
      #
      # @param request_options [Hash]
      # @param params [Streak_crm::Tasks::Types::TaskUpdateBody]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_key
      #
      # @example
      #   client.tasks.update_task(task_key: "taskKey")
      #
      # @return [Streak_crm::Types::Task]
      def update_task(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request_data = Streak_crm::Tasks::Types::TaskUpdateBody.new(params).to_h
        non_body_param_names = %w[taskKey]
        body = request_data.except(*non_body_param_names)

        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "POST",
          path: "v2/tasks/#{URI.encode_uri_component(params[:task_key].to_s)}",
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
          (response.body.to_s.empty? ? nil : Streak_crm::Types::Task.load(response.body))
        else
          error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
          raise error_class.new(response.body, code: code, headers: response.to_hash)
        end
      end

      # Deletes a task by key.
      #
      # @param request_options [Hash]
      # @param params [Hash]
      # @option request_options [String] :base_url
      # @option request_options [Hash{String => Object}] :additional_headers
      # @option request_options [Hash{String => Object}] :additional_query_parameters
      # @option request_options [Hash{String => Object}] :additional_body_parameters
      # @option request_options [Integer] :timeout_in_seconds
      # @option params [String] :task_key
      #
      # @example
      #   client.tasks.delete_task(task_key: "taskKey")
      #
      # @return [Streak_crm::Types::OperationResponse]
      def delete_task(request_options: {}, **params)
        params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
        request = Streak_crm::Internal::JSON::Request.new(
          base_url: request_options[:base_url],
          method: "DELETE",
          path: "v2/tasks/#{URI.encode_uri_component(params[:task_key].to_s)}",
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
