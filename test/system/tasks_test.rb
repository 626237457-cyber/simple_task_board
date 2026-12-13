require "application_system_test_case"

class TasksTest < ApplicationSystemTestCase
  setup do
    @project = projects(:one)
    @project.tasks.destroy_all
  end

  test "creating and deleting a task without page reloads" do
    skip "Skipping due to Windows Chrome 159 compatibility"

    visit project_path(@project)
  end
end
