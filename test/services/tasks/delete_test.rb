require "test_helper"

require "support/response_recording"

class DeleteTest < ActiveSupport::TestCase
  include ResponseRecording

  test "call" do
    VCR.use_cassette("tasks_delete") do
      @task_from_cassette = Task.new(id: 3, body: "New task",
                                     created_at: "2026-03-15T19:26:42.644Z",
                                     updated_at: "2026-03-15T19:26:42.644Z",
                                    )

      assert Tasks::Delete.call(@task_from_cassette.id)
    end
  end
end
