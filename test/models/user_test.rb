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
    User.create!(name: "John", email: "john@example.com")
    user = User.new(name: "Jane", email: "john@example.com")
    assert_not user.valid?
  end
end
