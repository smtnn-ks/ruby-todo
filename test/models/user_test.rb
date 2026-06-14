require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "downcases and strips email_address" do
    user = User.new(email_address: " DOWNCASED@EXAMPLE.COM ")
    assert_equal("downcased@example.com", user.email_address)
  end

  test "user has authored projects" do
    assert_equal [ projects(:work) ].sort, users(:chris).authored_projects.sort
  end

  test "user has projects" do
    assert_equal [ projects(:work), projects(:routine) ].sort, users(:david).projects.sort
  end
end
