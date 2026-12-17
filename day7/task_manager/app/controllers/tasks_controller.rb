class TasksController < ApplicationController
  before_action :set_task, only: %i[show edit update destroy toggle_status]

  def index
    @selected_status = valid_status_filter
    @task_counts = Task.group(:status).count
    @total_tasks = @task_counts.values.sum
    @tasks = filtered_tasks
  end

  def show
  end

  def new
    @task = Task.new
  end

  def edit
  end

  def create
    @task = Task.new(task_params)

    if @task.save
      redirect_to tasks_path, notice: "Task was created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @task.update(task_params)
      redirect_to @task, notice: "Task was updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def toggle_status
    @task.cycle_status!
    redirect_to tasks_path(status: valid_status_filter), notice: "Task moved to #{@task.status.humanize.downcase}.", status: :see_other
  end

  def destroy
    @task.destroy!
    redirect_to tasks_path, notice: "Task was deleted.", status: :see_other
  end

  private

  def set_task
    @task = Task.find(params.expect(:id))
  end

  def valid_status_filter
    status = params[:status].to_s
    return status if Task::STATUSES.include?(status)

    nil
  end

  def filtered_tasks
    if @selected_status.present?
      Task.by_status(@selected_status).ordered
    else
      Task.ordered
    end
  end

  def task_params
    params.expect(task: %i[title description status priority due_date])
  end
end
