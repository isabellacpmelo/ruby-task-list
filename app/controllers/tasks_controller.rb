class TasksController < ApplicationController
  before_action :set_task_list
  before_action :set_task, only: %i[ show edit update destroy ]

  # GET /task_lists/1/tasks or /task_lists/1/tasks.json
  def index
    @tasks = @task_list.tasks
  end

  # GET /task_lists/1/tasks/1 or /task_lists/1/tasks/1.json
  def show
  end

  # GET /task_lists/1/tasks/new
  def new
    @task = @task_list.tasks.build
  end

  # GET /task_lists/1/tasks/1/edit
  def edit
  end

  # POST /task_lists/1/tasks or /task_lists/1/tasks.json
  def create
    @task = @task_list.tasks.build(task_params)

    respond_to do |format|
      if @task.save
        format.html { redirect_to [ @task_list, @task ], notice: "Task was successfully created." }
        format.json { render :show, status: :created, location: [ @task_list, @task ] }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @task.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /task_lists/1/tasks/1 or /task_lists/1/tasks/1.json
  def update
    respond_to do |format|
      if @task.update(task_params)
        format.html { redirect_to [ @task_list, @task ], notice: "Task was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: [ @task_list, @task ] }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @task.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /task_lists/1/tasks/1 or /task_lists/1/tasks/1.json
  def destroy
    @task.destroy!

    respond_to do |format|
      format.html { redirect_to [ @task_list, :tasks ], notice: "Task was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    def set_task_list
      @task_list = TaskList.find(params[:task_list_id])
    end

    def set_task
      @task = @task_list.tasks.find(params[:id])
    end

    def task_params
      params.fetch(:task, {}).permit(:title, :description, :completed, :priority, :due_date, :position)
    end
end
