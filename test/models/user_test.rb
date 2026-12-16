require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "new accounts have guest privileges" do
    user = User.create!(email: "new@example.com", password: SecureRandom.hex(10))
    assert_equal "guest", user.role
    assert_not user.admin?
    assert_not user.update(role: "unknown")
  end
end
