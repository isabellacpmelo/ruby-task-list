require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "validates presence of title" do
    task = Task.new(title: nil)
    assert_not task.valid?
  end

  test "valid task has title" do
    task = Task.new(title: "Buy milk")
    assert task.valid?
  end

  test "validates priority inclusion" do
    task = Task.new(title: "Task", priority: 99)
    assert_not task.valid?
  end
end
