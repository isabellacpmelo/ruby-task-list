require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "validates presence of name" do
    user = User.new(name: nil, email: "test@example.com")
    assert_not user.valid?
  end

  test "validates presence of email" do
    user = User.new(name: "John", email: nil)
    assert_not user.valid?
  end

  test "validates uniqueness of email" do
    existing_user = users(:one)
    user = User.new(name: "Another User", email: existing_user.email)
    assert_not user.valid?
  end
end
