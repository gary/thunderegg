require "test_helper"

require "support/response_recording"

class UpdateTest < ActiveSupport::TestCase
  include ResponseRecording

  test "call" do
    VCR.use_cassette("tasks_update") do
      @task = Task.new(id: 1, body: "foo",
                       created_at: "2026-03-13T17:22:28.839Z",
                       updated_at: "2026-03-13T17:22:28.839Z",
                      )

      updated = Tasks::Update.call({ id: 1, body: "oof" })

      assert_equal @task.id, updated.id
      assert_equal "oof", updated.body
    end
  end
end
