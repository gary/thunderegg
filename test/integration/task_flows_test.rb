require "test_helper"

class TaskFlowsTest < ActionDispatch::IntegrationTest
  test "can create a task" do
    get "/tasks/new"
    assert_response :success

    post "/tasks/",
         params: { task: { body: "smarty" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success
    assert_dom "div", "Body: smarty"
  end
end
