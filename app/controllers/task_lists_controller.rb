class TaskListsController < ApplicationController
  before_action :set_task_list, only: %i[ show edit update destroy ]
  before_action :set_user

  # GET /task_lists or /task_lists.json
  def index
    @task_lists = @user.task_lists.includes(:tasks)
  end

  # GET /task_lists/1 or /task_lists/1.json
  def show
  end

  # GET /task_lists/new
  def new
    @task_list = @user.task_lists.build
  end

  # GET /task_lists/1/edit
  def edit
  end

  # POST /task_lists or /task_lists.json
  def create
    @task_list = @user.task_lists.build(task_list_params)

    respond_to do |format|
      if @task_list.save
        format.html { redirect_to task_lists_path, notice: "Lista criada com sucesso." }
        format.json { render :show, status: :created, location: @task_list }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @task_list.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /task_lists/1 or /task_lists.json
  def update
    respond_to do |format|
      if @task_list.update(task_list_params)
        format.html { redirect_to task_lists_path, notice: "Lista atualizada com sucesso.", status: :see_other }
        format.json { render :show, status: :ok, location: @task_list }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @task_list.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /task_lists/1 or /task_lists.json
  def destroy
    @task_list.destroy!

    respond_to do |format|
      format.html { redirect_to task_lists_path, notice: "Lista excluída com sucesso.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    def set_user
      @user = User.first || User.create!(name: "Default User", email: "user@example.com")
    end

    def set_task_list
      @task_list = TaskList.find(params.expect(:id))
    end

    def task_list_params
      params.fetch(:task_list, {}).permit(:title, :description)
    end
end
