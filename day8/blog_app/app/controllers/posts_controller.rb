class PostsController < ApplicationController
  before_action :set_post, only: %i[show edit update destroy]

  def index
    @filter = valid_filter
    @total_count = Post.count
    @published_count = Post.published_only.count
    @draft_count = @total_count - @published_count
    @posts = filtered_posts
  end

  def show
    @comments = @post.comments.chronological
    @comment = Comment.new
  end

  def new
    @post = Post.new(published: true)
  end

  def edit
  end

  def create
    @post = Post.new(post_params)

    if @post.save
      redirect_to @post, notice: "Post was created."
    else
      render :new, status: :unprocessable_content
    end
  end

  def update
    if @post.update(post_params)
      redirect_to @post, notice: "Post was updated.", status: :see_other
    else
      render :edit, status: :unprocessable_content
    end
  end

  def destroy
    @post.destroy!
    redirect_to posts_path, notice: "Post was deleted.", status: :see_other
  end

  private

  def set_post
    @post = Post.find(params.expect(:id))
  end

  def valid_filter
    filter = params[:filter].to_s
    return filter if %w[published drafts].include?(filter)

    nil
  end

  def filtered_posts
    scope = Post.includes(:comments).recent
    if @filter == "published"
      scope.published_only
    elsif @filter == "drafts"
      scope.drafts_only
    else
      scope
    end
  end

  def post_params
    params.expect(post: %i[title body author_name published])
  end
end
