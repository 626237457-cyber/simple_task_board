class TasksController < ApplicationController
  before_action :set_project
  before_action :set_task, only: %i[ show edit update destroy ]

  def index
    @tasks = @project.tasks
  end

  def show
  end

  def new
    @task = @project.tasks.build
  end

  def edit
  end

  # 核心改造 1：Create 支持 Turbo Stream
  def create
    @task = @project.tasks.build(task_params)
    respond_to do |format|
      if @task.save
        format.html { redirect_to project_task_path(@project, @task), notice: "Task was successfully created." }
        format.turbo_stream # 默认寻找 create.turbo_stream.erb
      else
        format.html { render :new, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace("new_task", partial: "tasks/form", locals: { task: @task, project: @project }) }
      end
    end
  end

  # 核心改造 2：Update 支持 Turbo Stream
  def update
    respond_to do |format|
      if @task.update(task_params)
        format.html { redirect_to project_task_path(@project, @task), notice: "Task was successfully updated." }
        format.turbo_stream # 默认寻找 update.turbo_stream.erb
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.turbo_stream { render turbo_stream: turbo_stream.replace(dom_id(@task), partial: "tasks/form", locals: { task: @task, project: @project }) }
      end
    end
  end

  # 核心改造 3：Destroy 支持 Turbo Stream
  def destroy
    @task.destroy!
    respond_to do |format|
      format.html { redirect_to project_tasks_path(@project), notice: "Task was successfully destroyed.", status: :see_other }
      format.turbo_stream # 默认寻找 destroy.turbo_stream.erb
    end
  end

  private
    def set_project
      @project = Project.find(params[:project_id])
    end

    def set_task
      @task = @project.tasks.find(params[:id])
    end

    def task_params
      params.require(:task).permit(:title, :completed, :due_date)
    end
end
