# frozen_string_literal: true

require "test_helper"

describe StreakCRM::Internal::Types::Boolean do
  describe ".coerce" do
    it "coerces true/false" do
      assert StreakCRM::Internal::Types::Boolean.coerce(true)
      refute StreakCRM::Internal::Types::Boolean.coerce(false)
    end

    it "coerces an Integer" do
      assert StreakCRM::Internal::Types::Boolean.coerce(1)
      refute StreakCRM::Internal::Types::Boolean.coerce(0)
    end

    it "coerces a String" do
      assert StreakCRM::Internal::Types::Boolean.coerce("1")
      assert StreakCRM::Internal::Types::Boolean.coerce("true")
      refute StreakCRM::Internal::Types::Boolean.coerce("0")
    end

    it "passes through other values with strictness off" do
      obj = Object.new

      assert_equal obj, StreakCRM::Internal::Types::Boolean.coerce(obj)
    end

    it "raises an error with other values with strictness on" do
      assert_raises StreakCRM::Internal::Errors::TypeError do
        StreakCRM::Internal::Types::Boolean.coerce(Object.new, strict: true)
      end
    end
  end
end
