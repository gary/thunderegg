require "test_helper"

require "support/response_recording"

class ShowTest < ActiveSupport::TestCase
  include ResponseRecording

  test "call" do
    VCR.use_cassette("tasks_show") do
      @task = Task.new(id: 1, body: "foo",
                       created_at: "2026-03-13T18:19:29.369Z",
                       updated_at: "2026-03-13T18:19:29.369Z",
                      )

      result = Tasks::Show.call(1)

      # No visible difference in the Task#inspect output.
      # You should look at the implementation of #== on Task or its members.
      assert_kind_of Task, result
      assert_equal 1, result.id
      assert_equal "foo", result.body
      assert_equal "2026-03-13T18:19:29.369Z", result.created_at
      assert_equal "2026-03-13T18:19:29.369Z", result.updated_at
    end
  end
end
