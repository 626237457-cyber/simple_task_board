# Route Reference

## Projects
- `GET /projects` - List projects (supports `?search=`, `?sort=`, `?page=`)
- `GET /projects/:id` - Show project and its tasks
- `GET /projects/new` - New project form
- `POST /projects` - Create project
- `GET /projects/:id/edit` - Edit project form
- `PATCH/PUT /projects/:id` - Update project
- `DELETE /projects/:id` - Delete project

## Tasks (Nested under Projects)
- `GET /projects/:project_id/tasks` - List tasks
- `GET /projects/:project_id/tasks/:id` - Show task
- `GET /projects/:project_id/tasks/new` - New task form
- `POST /projects/:project_id/tasks` - Create task
- `GET /projects/:project_id/tasks/:id/edit` - Edit task form
- `PATCH/PUT /projects/:project_id/tasks/:id` - Update task
- `DELETE /projects/:project_id/tasks/:id` - Delete task