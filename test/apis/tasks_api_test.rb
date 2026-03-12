require "test_helper"

require "support/response_recording"

class TasksApiTest < ActiveSupport::TestCase
  include ResponseRecording

  setup do
    @api = TasksApi.new
    @tasks = <<~JSON
        [
          { "description": "party" },
          { "description": "harty" }
        ]
      JSON
  end

  test "create_task" do
    VCR.use_cassette("tasks_create") do
      response = @api.create_task(**{ body: "valid param" })

      assert_kind_of Numeric, response["id"]
      assert_equal "valid param", response["body"]
      assert response.key?("created_at")
      assert response.key?("updated_at")
    end
  end
end
