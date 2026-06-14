require "test_helper"

class ProjectTest < ActiveSupport::TestCase
  test "project has author" do
    assert_equal users(:chris), projects(:work).author
  end

  test "project has users" do
    assert_equal [ users(:chris), users(:david) ].sort, projects(:work).users.sort
  end

  test "project has tasks" do
    assert_equal [ tasks(:meeting), tasks(:code_review) ].sort, projects(:work).tasks.sort
    end
end
