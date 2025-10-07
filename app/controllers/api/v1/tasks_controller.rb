class Api::V1::TasksController < ApplicationController
  include Authenticable

  def index
    @tasks = @current_user.boards.find(params[:board_id]).tasks
    render json: @tasks, status: :ok
  end

  def create
    board = @current_user.boards.find(params[:board_id])
    task = board.tasks.new(task_params)
    if task.save
      render json: task
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def task_params
    params.require(:task).permit(:title, :description)
  end
end
