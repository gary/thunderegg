require "test_helper"

require "support/response_recording"

class Tasks::SearchApiTest < ActiveSupport::TestCase
  include ResponseRecording

  test "search" do
    VCR.use_cassette("tasks_search") do
      @api = Tasks::SearchApi.new

      response = @api.search("foo & bar")

      assert_equal 1, response.size
      result = response.first
      assert_kind_of Numeric, result["id"]
      assert_equal "foo bar", result["body"]
      assert result.key?("created_at")
      assert result.key?("updated_at")
    end
  end
end
