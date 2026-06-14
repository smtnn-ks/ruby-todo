require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "task has project" do
    assert_equal projects(:work), tasks(:code_review).project
  end
end
