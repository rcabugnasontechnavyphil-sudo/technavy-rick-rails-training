require "test_helper"

class TaskTest < ActiveSupport::TestCase
  test "is valid with title and allowed status" do
    task = Task.new(title: "Write migrations", status: "pending")
    assert task.valid?
  end

  test "is invalid without title" do
    task = Task.new(status: "pending")
    assert_not task.valid?
    assert_includes task.errors[:title], "can't be blank"
  end

  test "is invalid with unsupported status" do
    task = Task.new(title: "Bad status", status: "archived")
    assert_not task.valid?
    assert_includes task.errors[:status], "is not included in the list"
  end
end
