require "test_helper"

class TasksApiTest < ActiveSupport::TestCase
  # include HTTParty::StubResponse

  setup do
    @api = TasksApi.new("bill", "joe")
    @tasks = <<~JSON
        [
          { "description": "party" },
          { "description": "harty" }
        ]
      JSON
  end

  test "fail" do
    stub_request(:get, "http://siphon/tasks?page=joe&site=bill").
      with(
        headers: {
          'Accept'=>'*/*',
          'Accept-Encoding'=>'gzip;q=1.0,deflate;q=0.6,identity;q=0.3',
          'User-Agent'=>'Ruby'
        }).
      to_return(status: 200, body: "", headers: {})

    # stub_request(:get, "http://siphon/tasks").to_return(@tasks)

    assert_equal "NO", @api.tasks
  end
end
