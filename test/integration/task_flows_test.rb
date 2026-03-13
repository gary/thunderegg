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

  test "can update a task" do
    post "/tasks/",
         params: { task: { body: "changeling" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success

    @existing_task_id = first_task_id(response.body)

    get "/tasks/#{@existing_task_id}"
    assert_response :success
    assert_dom "div", "Body: bar"

    put "/tasks/#{@existing_task_id}",
        params: { task: { id: @existing_task_id, body: "changeling" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success
    assert_dom "div", "Body: changeling"
  end

  private

  def first_task_id(body)
    doc = Nokogiri::Slop(body)

    # div[id=tasks] div[id^=task_]:first
    refute_nil first_id = doc.html.body.div.div[0].attribute_nodes[0].value

    first_id[/[0-9]+\Z/]
  end
end
