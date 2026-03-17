require "test_helper"

require "support/response_recording"

class SearchTest < ActiveSupport::TestCase
  include ResponseRecording

  test "valid search" do
    VCR.use_cassette("tasks_search") do
      result = Tasks::Search.call("foo & bar")

      assert_equal 1, result.size

      @task = result.first

      assert_kind_of Numeric, @task.id
      assert_equal "foo bar", @task.body
      assert @task.created_at
      assert @task.updated_at
    end
  end

  test "invalid search" do
    VCR.use_cassette("tasks_invalid_search") do
      result = Tasks::Search.call("foo bar")

      assert_empty result
    end
  end
end
