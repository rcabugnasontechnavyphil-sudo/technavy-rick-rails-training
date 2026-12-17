require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "is valid with title, status, and priority" do
    task = Task.new(title: "Style form", status: "pending", priority: "medium")
    assert task.valid?
  end

  test "is invalid without title" do
    task = Task.new(status: "pending", priority: "medium")
    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end

  test "is invalid with unsupported status or priority" do
    task = Task.new(title: "Check rules", status: "archived", priority: "urgent")
    assert_not task.valid?
    assert_includes task.errors[:status], "is not included in the list"
    assert_includes task.errors[:priority], "is not included in the list"
  end

  test "cycle_status! moves through pending, in_progress, and done" do
    task = tasks(:one)
    assert_equal "pending", task.status

    task.cycle_status!
    assert_equal "in_progress", task.status

    task.cycle_status!
    assert_equal "done", task.status

    task.cycle_status!
    assert_equal "pending", task.status
  end

  test "overdue? is true only when past due date and not done" do
    overdue_task = Task.new(title: "Past due", status: "pending", priority: "high", due_date: Date.current - 1.day)
    completed_task = Task.new(title: "Finished", status: "done", priority: "high", due_date: Date.current - 1.day)

    assert overdue_task.overdue?
    assert_not completed_task.overdue?
  end
end
