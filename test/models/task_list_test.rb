require "test_helper"

class TaskListTest < ActiveSupport::TestCase
  test "validates presence of title" do
    task_list = TaskList.new(title: nil)
    assert_not task_list.valid?
  end

  test "valid task list has title" do
    task_list = TaskList.new(title: "Shopping List")
    assert task_list.valid?
  end
end
