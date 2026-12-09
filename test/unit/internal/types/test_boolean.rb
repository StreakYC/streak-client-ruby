# frozen_string_literal: true

require "test_helper"

describe Streak_crm::Internal::Types::Boolean do
  describe ".coerce" do
    it "coerces true/false" do
      assert Streak_crm::Internal::Types::Boolean.coerce(true)
      refute Streak_crm::Internal::Types::Boolean.coerce(false)
    end

    it "coerces an Integer" do
      assert Streak_crm::Internal::Types::Boolean.coerce(1)
      refute Streak_crm::Internal::Types::Boolean.coerce(0)
    end

    it "coerces a String" do
      assert Streak_crm::Internal::Types::Boolean.coerce("1")
      assert Streak_crm::Internal::Types::Boolean.coerce("true")
      refute Streak_crm::Internal::Types::Boolean.coerce("0")
    end

    it "passes through other values with strictness off" do
      obj = Object.new

      assert_equal obj, Streak_crm::Internal::Types::Boolean.coerce(obj)
    end

    it "raises an error with other values with strictness on" do
      assert_raises Streak_crm::Internal::Errors::TypeError do
        Streak_crm::Internal::Types::Boolean.coerce(Object.new, strict: true)
      end
    end
  end
end
