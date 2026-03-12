require "test_helper"

class TasksApiTest < ActiveSupport::TestCase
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
    task = <<~JSON
      {
         "id":1,
         "body":"valid param",
         "created_at":"2026-03-11T15:51:29.183Z",
         "updated_at":"2026-03-11T15:51:29.183Z"
      }
   JSON

    stub_request(:post, "http://localhost:3001/tasks").
      with(
        body: "valid param",
        headers: {
          "Accept"=>"*/*",
          "Accept-Encoding"=>"gzip;q=1.0,deflate;q=0.6,identity;q=0.3",
          "User-Agent"=>"Ruby"
        }).
      to_return(status: 200,
        body: task,
        headers: {})

    response = @api.create_task(body: "valid param")

    assert_equal task, response.body
  end
end
