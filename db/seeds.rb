project = Project.create!(
  name: "Course Project",
  description: "Final project task board"
)

Task.create!(
  title: "Set up Rails application",
  completed: true,
  due_date: Date.today,
  project: project
)

Task.create!(
  title: "Build CRUD workflow",
  completed: false,
  due_date: Date.today + 7,
  project: project
)
