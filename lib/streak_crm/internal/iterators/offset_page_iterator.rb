# frozen_string_literal: true

module Streak_crm
  module Internal
    class OffsetPageIterator
      include Enumerable

      # The raw HTTP response from the most recent page response.
      # @return [Net::HTTPResponse, nil]
      attr_reader :http_response

      # Instantiates an OffsetPageIterator, an Enumerable class which wraps calls to an offset-based paginated API and yields pages of items from it.
      #
      # @param initial_page [Integer] The initial page to use when iterating, if any.
      # @param item_field [Symbol, Array<Symbol>] The field (or nested path) to pull the list of items to iterate over.
      # @param has_next_field [Symbol, Array<Symbol>] The field (or nested path) to pull the boolean of whether a next page exists from, if any.
      # @param step [Boolean] If true, treats the page number as a true offset (i.e. increments the page number by the number of items returned from each call rather than just 1)
      # @param total_field [Symbol, Array<Symbol>, nil] The total item count field.
      # @param start_field [Symbol, Array<Symbol>, nil] The starting item offset field.
      # @param page_size [Integer, Float, nil] The effective request page size.
      # @param block [Proc] A block which is responsible for receiving a page number to use and returning the given page from the API.
      #   The block should return a two-element array: [parsed_page, raw_http_response].
      # @return [Streak_crm::Internal::OffsetPageIterator]
      def initialize(initial_page:, item_field:, has_next_field:, step:, total_field: nil, start_field: nil,
                     page_size: nil, &block)
        @initial_page = initial_page || (step ? 0 : 1)
        @item_field = item_field
        @has_next_field = has_next_field
        @step = step
        @total_field = total_field
        @start_field = start_field
        @page_size = page_size
        @get_next_page = block
        @http_response = nil
        @first_page_requested = false
        @first_page = nil
        rewind
      end

      # Sends the request for the first page now instead of on the first iteration, so an API error for that page
      # is raised here. The page is kept, and every loop that starts from the first page reuses it instead of
      # requesting it again (an empty first page ends those loops without a new request). Does nothing if the first
      # page was already requested.
      #
      # @return [self]
      def load_first_page
        return self if @first_page_requested

        @first_page = fetch_page(@initial_page)
        rewind
        self
      end

      # Uses the first page that `other` loaded with `load_first_page`, unless this iterator already sent a request.
      #
      # @param other [Streak_crm::Internal::OffsetPageIterator]
      # @return [NilClass]
      def reuse_first_page(other)
        return if @first_page_requested || other.first_page.nil?

        @first_page = other.first_page
        rewind
      end

      # Iterates over each page returned by the API, starting again from the first page on every call.
      #
      # @param block [Proc] The block which each retrieved page is yielded to.
      # @return [NilClass, Enumerator] An Enumerator when no block is given.
      def each(&block)
        return enum_for(:each) unless block_given?

        rewind
        while (page = next_page)
          block.call(page)
        end
      end

      # Resets page-by-page iteration (`next_page` / `next?`) to the first page.
      #
      # @return [NilClass]
      def rewind
        @page_number = @initial_page
        # A cache of whether the API has another page, if it gives us that information...
        @has_next_page = nil
        # ...or the actual next page, preloaded, if it doesn't. A first page kept by `load_first_page` is reused.
        @next_page = @first_page
        nil
      end

      # Whether another page will be available from the API.
      #
      # @return [Boolean]
      def next?
        return false if @page_number.nil?

        return @has_next_page unless @has_next_page.nil?

        @next_page = next_nonempty_page
        !@next_page.nil?
      end

      # Returns the next page from the API.
      def next_page
        return nil if @page_number.nil?

        this_page = next_nonempty_page
        return nil if this_page.nil?

        @next_page = nil
        count = read_field(this_page, @item_field).length
        @has_next_page = continuation(this_page, count)
        increment = @step ? count : 1
        @page_number = @has_next_page == false ? nil : @page_number + increment
        this_page
      end

      protected

      attr_reader :first_page

      private

      def next_nonempty_page
        page = @next_page || fetch_page(@page_number)
        while read_field(page, @item_field).to_a.empty?
          unless @has_next_field && read_field(page, @has_next_field) == true
            @page_number = nil
            return nil
          end

          @page_number += 1 unless @step
          page = fetch_page(@page_number)
        end
        page
      end

      def continuation(page, count)
        return read_field(page, @has_next_field) == true if @has_next_field

        if @total_field && @start_field
          total = read_field(page, @total_field)
          start = read_field(page, @start_field)
          return false if !total.nil? && !start.nil? && start + count >= total
        end

        return false if !@page_size.nil? && count < @page_size

        nil
      end

      def fetch_page(page_number)
        result = @get_next_page.call(page_number)
        @first_page_requested = true
        if result.is_a?(Array)
          fetched_page, raw_response = result
          @http_response = raw_response
          fetched_page
        else
          result
        end
      end

      # Reads a field from an API response, walking through enclosing objects when the field is nested.
      #
      # @param value [Object, nil] The API response.
      # @param field [Symbol, Array<Symbol>] The field name, or the path of field names for a nested field.
      # @return [Object, nil]
      def read_field(value, field)
        Array(field).reduce(value) { |object, name| object&.send(name) }
      end
    end
  end
end
