class Api::V1::CommentsController < ApplicationController
  include Authenticable

  def create
    task = Task.find(params[:task_id])
    comment = task.comments.new(comment_params.merge(user: @current_user))
    if comment.save
      render json: comment
    else
      render json: { errors: comment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
