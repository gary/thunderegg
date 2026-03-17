require "test_helper"

class TaskSearchTest < ActionDispatch::IntegrationTest
  test "can search for a task" do
    get "/tasks/new"
    assert_response :success

    post "/tasks/",
         params: { task: { body: "tester" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success

    get "/tasks/searches",
        params: { query: "tester" }
    assert_response :success
    assert_dom "div", "Body: tester"
  end
end
