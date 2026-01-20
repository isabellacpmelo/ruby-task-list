require "test_helper"

class TaskTest < ActiveSupport::TestCase
  setup do
    @task_list = task_lists(:one)
  end

  test "validates presence of title" do
    task = Task.new(title: nil, task_list: @task_list)
    assert_not task.valid?
  end

  test "valid task has title and task_list" do
    task = Task.new(title: "Buy milk", task_list: @task_list)
    assert task.valid?
  end

  test "validates priority inclusion" do
    task = Task.new(title: "Task", priority: 99, task_list: @task_list)
    assert_not task.valid?
  end
end
