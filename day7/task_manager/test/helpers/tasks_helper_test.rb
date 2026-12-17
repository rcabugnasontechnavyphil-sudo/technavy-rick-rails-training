require "test_helper"

class TasksHelperTest < ActionView::TestCase
  test "returns readable status label" do
    assert_equal "In Progress", status_label("in_progress")
  end

  test "returns fallback text when due_date is nil" do
    task = Task.new(title: "No date")
    assert_equal "No due date", formatted_due_date(task)
  end

  test "highlights overdue due dates in rose" do
    task = Task.new(title: "Late", status: "pending", due_date: Date.current - 2.days)
    assert_includes due_date_classes(task), "text-rose-600"
  end
end
