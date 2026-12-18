require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @published_post = posts(:published_post)
    @draft_post = posts(:draft_post)
  end

  test "should get index and display comment counts" do
    get posts_url
    assert_response :success
    assert_includes response.body, @published_post.title
    assert_includes response.body, "2 comments"
  end

  test "should filter published and draft posts" do
    get posts_url(filter: "drafts")
    assert_response :success
    assert_includes response.body, @draft_post.title
    assert_not_includes response.body, @published_post.title
  end

  test "should show post with its comments" do
    get post_url(@published_post)
    assert_response :success
    assert_includes response.body, comments(:first_comment).body
    assert_includes response.body, comments(:second_comment).body
  end

  test "should create post" do
    assert_difference("Post.count") do
      post posts_url, params: {
        post: {
          title: "Testing associations",
          body: "Writing controller tests for related models.",
          author_name: "Rick",
          published: true
        }
      }
    end

    assert_redirected_to post_url(Post.last)
  end

  test "should reject invalid post" do
    assert_no_difference("Post.count") do
      post posts_url, params: {
        post: { title: "", body: "no", author_name: "", published: true }
      }
    end

    assert_response :unprocessable_content
  end

  test "should update post" do
    patch post_url(@published_post), params: {
      post: { title: "Updated Post Title" }
    }
    assert_redirected_to post_url(@published_post)
    assert_equal "Updated Post Title", @published_post.reload.title
  end

  test "should destroy post and cascade comments" do
    assert_difference("Post.count", -1) do
      assert_difference("Comment.count", -2) do
        delete post_url(@published_post)
      end
    end

    assert_redirected_to posts_url
  end
end
