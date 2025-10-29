class TasksController < ApplicationController
  before_action :set_task, only: %i[ show edit update destroy complete ]
  before_action :set_project, only: %i[ new create ]

  def index
    @tasks = Task.order(created_at: :desc)
  end

  def show; end

  def new
    @task = Task.new(project: @project)
  end

  def edit; end

  def create
    @task = Task.new(task_params)
    if @task.save
      redirect_to @task, notice: "Task was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @task.update(task_params)
      # if task becomes completed, model callback will destroy it
      if @task.destroyed?
        redirect_to tasks_url, notice: "Task was completed and removed."
      else
        redirect_to @task, notice: "Task was successfully updated."
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to tasks_url, notice: "Task was successfully destroyed."
  end

  def complete
    @task.update(completed: true)
    redirect_to tasks_url, notice: "Task was completed and removed."
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def set_project
    @project = Project.find_by(id: params[:project_id])
  end

  def task_params
    params.require(:task).permit(:title, :description, :due_date, :completed, :project_id, :attachment)
  end
end


