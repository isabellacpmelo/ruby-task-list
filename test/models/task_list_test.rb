require "test_helper"

class TaskListTest < ActiveSupport::TestCase
  setup do
    @user = users(:one)
  end

  test "validates presence of title" do
    task_list = TaskList.new(title: nil, user: @user)
    assert_not task_list.valid?
  end

  test "valid task list has title and user" do
    task_list = TaskList.new(title: "Shopping List", user: @user)
    assert task_list.valid?
  end
end
