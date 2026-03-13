require "test_helper"

require "support/response_recording"

class ListAllTest < ActiveSupport::TestCase
  include ResponseRecording

  test "call" do
    VCR.use_cassette("tasks_all") do
      assert_equal %w[foo bar baz], Tasks::ListAll.call.map(&:body)
    end
  end
end
