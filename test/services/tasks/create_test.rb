require "test_helper"

require "support/response_recording"

class CreateTest < ActiveSupport::TestCase
  include ResponseRecording

  test "call" do
    VCR.use_cassette("tasks_create") do
      @task = Task.new(id: 17, body: "valid param",
                       created_at: "2026-03-13T17:22:28.839Z",
                       updated_at: "2026-03-13T17:22:28.839Z",
                      )

      result = Tasks::Create.call({ body: "valid param" })

      # No visible difference in the Task#inspect output.
      # You should look at the implementation of #== on Task or its members.
      assert_equal @task.id, result.id
      assert_equal @task.body, result.body
      assert_equal @task.created_at, result.created_at
      assert_equal @task.updated_at, result.updated_at
    end
  end
end
