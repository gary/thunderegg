require "test_helper"

require "support/response_recording"

class Tasks::RestApiTest < ActiveSupport::TestCase
  include ResponseRecording

  setup do
    @api = Tasks::RestApi.new
    @tasks = <<~JSON
        [
          { "description": "party" },
          { "description": "harty" }
        ]
      JSON
  end

  test "create" do
    VCR.use_cassette("tasks_create") do
      response = @api.create(**{ body: "valid param" })

      assert_kind_of Numeric, response["id"]
      assert_equal "valid param", response["body"]
      assert response.key?("created_at")
      assert response.key?("updated_at")
    end
  end

  test "show" do
    VCR.use_cassette("tasks_show") do
      response = @api.show(1)

      assert_kind_of Numeric, response["id"]
      assert_equal "foo", response["body"]
      assert response.key?("created_at")
      assert response.key?("updated_at")
    end
  end

  test "update" do
    VCR.use_cassette("tasks_update") do
      orig = @api.show(1)

      assert_equal "foo", orig["body"]

      response = @api.update(**{ id: 1, body: "oof" })

      assert_equal 1, response["id"]
      assert_equal "oof", response["body"]
      assert response.key?("created_at")
      assert response.key?("updated_at")
    end
  end

  test "delete" do
    VCR.use_cassette("tasks_delete") do
      orig = @api.show(3)

      assert_equal "New task", orig["body"]

      response = @api.delete(3)

      assert_equal 204, response.code
      assert_nil response.body
    end
  end
end
