require "test_helper"

class TasksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project = projects(:one)
    @task = tasks(:one)
  end

  test "should get index" do
    get project_tasks_url(@project)
    assert_response :success
  end

  test "should get new" do
    get new_project_task_url(@project)
    assert_response :success
  end

  test "should create task" do
    assert_difference("Task.count") do
      post project_tasks_url(@project), params: { task: { title: @task.title, completed: @task.completed, due_date: @task.due_date } }
    end
    assert_redirected_to project_task_url(@project, Task.last)
  end

  test "should show task" do
    get project_task_url(@project, @task)
    assert_response :success
  end

  test "should get edit" do
    get edit_project_task_url(@project, @task)
    assert_response :success
  end

  test "should update task" do
    patch project_task_url(@project, @task), params: { task: { title: @task.title, completed: @task.completed, due_date: @task.due_date } }
    assert_redirected_to project_task_url(@project, @task)
  end

  test "should destroy task" do
    assert_difference("Task.count", -1) do
      delete project_task_url(@project, @task)
    end
    assert_redirected_to project_tasks_url(@project)
  end
end
