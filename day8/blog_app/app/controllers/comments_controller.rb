class CommentsController < ApplicationController
  before_action :set_post
  before_action :set_comment, only: :destroy

  def create
    @comment = @post.comments.build(comment_params)

    if @comment.save
      redirect_to @post, notice: "Comment was added."
    else
      @comments = @post.comments.chronological
      render "posts/show", status: :unprocessable_content
    end
  end

  def destroy
    @comment.destroy!
    redirect_to @post, notice: "Comment was removed.", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params.expect(:post_id))
  end

  def set_comment
    @comment = @post.comments.find(params.expect(:id))
  end

  def comment_params
    params.expect(comment: %i[author_name body])
  end
end
