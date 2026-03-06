require "test_helper"

class TaskTest < ActiveSupport::TestCase
  setup do
    @task = Task.new
  end

  test "presence validation" do
    @task.body = nil

    assert_not @task.valid?
  end
end
