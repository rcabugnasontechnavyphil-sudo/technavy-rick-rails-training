require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "is valid when attached to a post with author_name and body" do
    comment = Comment.new(
      post: posts(:published_post),
      author_name: "Rick",
      body: "Helpful explanation."
    )
    assert comment.valid?
  end

  test "is invalid without a post, author_name, or body" do
    comment = Comment.new(author_name: "", body: "")
    assert_not comment.valid?
    assert_includes comment.errors[:post], "must exist"
    assert_includes comment.errors[:author_name], "can't be blank"
    assert_includes comment.errors[:body], "can't be blank"
  end
end
