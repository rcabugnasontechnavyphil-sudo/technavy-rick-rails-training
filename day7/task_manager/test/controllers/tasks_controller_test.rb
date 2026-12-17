require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @task = tasks(:one)
  end

  test "should get index" do
    get tasks_url
    assert_response :success
    assert_includes response.body, @task.title
  end

  test "should filter tasks by status" do
    get tasks_url(status: "pending")
    assert_response :success
    assert_includes response.body, tasks(:one).title
    assert_not_includes response.body, tasks(:two).title
  end

  test "should get new" do
    get new_task_url
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count") do
      post tasks_url, params: {
        task: {
          title: "Build Tailwind card",
          description: "Add padding and border radius",
          status: "pending",
          priority: "high",
          due_date: Date.current
        }
      }
    end

    assert_redirected_to tasks_url
  end

  test "should reject blank title on create" do
    assert_no_difference("Task.count") do
      post tasks_url, params: {
        task: { title: "", status: "pending", priority: "medium" }
      }
    end

    assert_response :unprocessable_content
  end

  test "should show task" do
    get task_url(@task)
    assert_response :success
  end

  test "should get edit" do
    get edit_task_url(@task)
    assert_response :success
  end

  test "should update task" do
    patch task_url(@task), params: {
      task: { title: "Updated title", status: "done", priority: "low" }
    }
    assert_redirected_to task_url(@task)
  end

  test "should toggle task status" do
    patch toggle_status_task_url(@task)
    assert_redirected_to tasks_url
    assert_equal "in_progress", @task.reload.status
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete task_url(@task)
    end

    assert_redirected_to tasks_url
  end
end
