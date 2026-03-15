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

    @task_id = select_task_id(response.body)
    assert_select "div:match('id', ?)", :"task_#{@task_id}" do |e|
      assert_equal 1, e.size
    end
    assert_dom "div", "Body: changeling"

    put "/tasks/#{@task_id}",
        params: { task: { id: @task_id, body: "changeling, changed" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success

    assert_dom "div", "Body: changeling, changed"
  end

  test "can delete a task" do
    post "/tasks/",
         params: { task: { body: "Short lived" } }
    assert_response :redirect
    follow_redirect!
    assert_response :success

    @task_id = select_task_id(response.body)
    assert_select "div:match('id', ?)", :"task_#{@task_id}" do |e|
      assert_equal 1, e.size
    end
    assert_dom "div", "Body: Short lived"

    delete "/tasks/#{@task_id}"
    assert_response :redirect
    follow_redirect!
    assert_response :success
  end

  private

  def select_task_id(body)
    doc = Nokogiri::Slop(body)

    # div[id^=task_]:first
    first_id = doc.html.body.div[0].attribute_nodes[0].value

    assert_match /[0-9]+/, first_id[/[0-9]+\Z/]
  end
end
