# frozen_string_literal: true

module Streak_crm
  module Pipelines
    module Stages
      class Client
        # @param client [Streak_crm::Internal::Http::RawClient]
        #
        # @return [void]
        def initialize(client:)
          @client = client
        end

        # Returns the pipeline's stages keyed by stage key.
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
        #   client.pipelines.stages.list(pipeline_key: "pipelineKey")
        #
        # @return [Hash[String, Streak_crm::Types::PipelineStage]]
        def list(request_options: {}, **params)
          params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
          request = Streak_crm::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Streak_crm::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            Streak_crm::Internal::Types::Utils.coerce(Internal::Types::Hash[String, Streak_crm::Types::PipelineStage], (response.body.to_s.empty? ? nil : JSON.parse(response.body, symbolize_names: true)))
          else
            error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Creates a stage at the end of the pipeline's stage order.
        #
        # @param request_options [Hash]
        # @param params [Streak_crm::Pipelines::Stages::Types::PipelineStageCreate]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :pipeline_key
        #
        # @example
        #   client.pipelines.stages.create(
        #     pipeline_key: "pipelineKey",
        #     name: "name"
        #   )
        #
        # @return [Streak_crm::Types::PipelineStage]
        def create(request_options: {}, **params)
          params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
          request_data = Streak_crm::Pipelines::Stages::Types::PipelineStageCreate.new(params).to_h
          non_body_param_names = %w[pipelineKey]
          body = request_data.except(*non_body_param_names)

          request = Streak_crm::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages",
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
            (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineStage.load(response.body))
          else
            error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Returns a stage in a pipeline.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :pipeline_key
        # @option params [String] :stage_key
        #
        # @example
        #   client.pipelines.stages.get(
        #     pipeline_key: "pipelineKey",
        #     stage_key: "stageKey"
        #   )
        #
        # @return [Streak_crm::Types::PipelineStage]
        def get(request_options: {}, **params)
          params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
          request = Streak_crm::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "GET",
            path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages/#{URI.encode_uri_component(params[:stage_key].to_s)}",
            request_options: request_options
          )
          begin
            response = @client.send(request)
          rescue Net::HTTPRequestTimeout
            raise Streak_crm::Errors::TimeoutError
          end
          code = response.code.to_i
          if code.between?(200, 299)
            (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineStage.load(response.body))
          else
            error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Updates the supplied stage name or colors.
        #
        # @param request_options [Hash]
        # @param params [Streak_crm::Pipelines::Stages::Types::PipelineStageUpdate]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :pipeline_key
        # @option params [String] :stage_key
        #
        # @example
        #   client.pipelines.stages.update(
        #     pipeline_key: "pipelineKey",
        #     stage_key: "stageKey"
        #   )
        #
        # @return [Streak_crm::Types::PipelineStage]
        def update(request_options: {}, **params)
          params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
          request_data = Streak_crm::Pipelines::Stages::Types::PipelineStageUpdate.new(params).to_h
          non_body_param_names = %w[pipelineKey stageKey]
          body = request_data.except(*non_body_param_names)

          request = Streak_crm::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "POST",
            path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages/#{URI.encode_uri_component(params[:stage_key].to_s)}",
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
            (response.body.to_s.empty? ? nil : Streak_crm::Types::PipelineStage.load(response.body))
          else
            error_class = Streak_crm::Errors::ResponseError.subclass_for_code(code)
            raise error_class.new(response.body, code: code, headers: response.to_hash)
          end
        end

        # Deletes an empty stage. The final stage in a pipeline cannot be deleted.
        #
        # @param request_options [Hash]
        # @param params [Hash]
        # @option request_options [String] :base_url
        # @option request_options [Hash{String => Object}] :additional_headers
        # @option request_options [Hash{String => Object}] :additional_query_parameters
        # @option request_options [Hash{String => Object}] :additional_body_parameters
        # @option request_options [Integer] :timeout_in_seconds
        # @option params [String] :pipeline_key
        # @option params [String] :stage_key
        #
        # @example
        #   client.pipelines.stages.delete(
        #     pipeline_key: "pipelineKey",
        #     stage_key: "stageKey"
        #   )
        #
        # @return [Streak_crm::Types::OperationResponse]
        def delete(request_options: {}, **params)
          params = Streak_crm::Internal::Types::Utils.normalize_keys(params)
          request = Streak_crm::Internal::JSON::Request.new(
            base_url: request_options[:base_url],
            method: "DELETE",
            path: "v2/pipelines/#{URI.encode_uri_component(params[:pipeline_key].to_s)}/stages/#{URI.encode_uri_component(params[:stage_key].to_s)}",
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
end
