class Api::V1::WorkspacesController < ApplicationController
  include Authenticable

  def index
    render json: @current_user.workspaces
  end

  def create
    workspace = @current_user.workspaces.new(workspace_params)
    if workspace.save
      render json: workspace
    else
      render json: { errors: workspace.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def workspace_params
    params.require(:workspace).permit(:name)
  end
end
