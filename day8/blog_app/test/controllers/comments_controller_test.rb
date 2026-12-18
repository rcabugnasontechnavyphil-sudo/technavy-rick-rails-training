require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @post = posts(:published_post)
    @comment = comments(:first_comment)
  end

  test "should create comment on a post" do
    assert_difference("Comment.count") do
      post post_comments_url(@post), params: {
        comment: {
          author_name: "Rick",
          body: "Testing nested comment creation."
        }
      }
    end

    assert_redirected_to post_url(@post)
    assert_equal @post, Comment.last.post
  end

  test "should reject invalid comment on a post" do
    assert_no_difference("Comment.count") do
      post post_comments_url(@post), params: {
        comment: { author_name: "", body: "" }
      }
    end

    assert_response :unprocessable_content
  end

  test "should destroy comment on a post" do
    assert_difference("Comment.count", -1) do
      delete post_comment_url(@post, @comment)
    end

    assert_redirected_to post_url(@post)
  end
end
