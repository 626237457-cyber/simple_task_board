class ProjectsController < ApplicationController
  before_action :set_project, only: %i[ show edit update destroy ]

  # GET /projects or /projects.json
  def index
    @projects = Project.all

    # 1. 过滤 (Filtering) - 根据名称搜索
    if params[:search].present?
      @projects = @projects.where("name LIKE ?", "%#{params[:search]}%")
    end

    # 2. 排序 (Sorting) - 根据创建时间或名称
    if params[:sort].present? && %w[name created_at].include?(params[:sort])
      @projects = @projects.order("#{params[:sort]} ASC")
    else
      @projects = @projects.order(created_at: :desc) # 默认最新在前
    end

    # 3. 分页 (Pagination) - 每页 5 条
    @page = params[:page].to_i > 0 ? params[:page].to_i : 1
    @per_page = 5
    @projects = @projects.limit(@per_page).offset((@page - 1) * @per_page)
  end

  # GET /projects/1 or /projects/1.json
  def show
  end

  # GET /projects/new
  def new
    @project = Project.new
  end

  # GET /projects/1/edit
  def edit
  end

  # POST /projects or /projects.json
  def create
    @project = Project.new(project_params)

    respond_to do |format|
      if @project.save
        format.html { redirect_to @project, notice: "Project was successfully created." }
        format.json { render :show, status: :created, location: @project }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @project.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /projects/1 or /projects/1.json
  def update
    respond_to do |format|
      if @project.update(project_params)
        format.html { redirect_to @project, notice: "Project was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @project }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @project.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /projects/1 or /projects/1.json
  def destroy
    @project.destroy!

    respond_to do |format|
      format.html { redirect_to projects_path, notice: "Project was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # 核心修改：使用 includes(:tasks) 预加载，避免 N+1 查询
    def set_project
      @project = Project.includes(:tasks).find(params.expect(:id))
    end

    def project_params
      params.expect(project: [ :name, :description ])
    end
end
