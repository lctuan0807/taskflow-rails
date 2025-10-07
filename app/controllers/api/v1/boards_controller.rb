class Api::V1::BoardsController < ApplicationController
  include Authenticable

  def index
    workspace = @current_user.workspaces.find(params[:workspace_id])
    render json: workspace.boards
  end

  def create
    workspace = @current_user.workspaces.find(params[:workspace_id])
    board = workspace.boards.new(board_params)
    if board.save
      render json: board
    else
      render json: { errors: board.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def board_params
    params.require(:board).permit(:name)
  end
end
