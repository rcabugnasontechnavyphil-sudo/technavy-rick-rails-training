require "test_helper"

class PostTest < ActiveSupport::TestCase
  test "is valid with title, body, author_name, and published flag" do
    post = Post.new(
      title: "Rails Migrations",
      body: "Always keep migrations and schema.rb in sync.",
      author_name: "Rick",
      published: true
    )
    assert post.valid?
  end

  test "is invalid without title, author_name, or enough body length" do
    post = Post.new(title: "", body: "Hi", author_name: "")
    assert_not post.valid?
    assert_includes post.errors[:title], "can't be blank"
    assert_includes post.errors[:author_name], "can't be blank"
    assert_includes post.errors[:body], "is too short (minimum is 5 characters)"
  end

  test "destroying a post also destroys its comments" do
    post = posts(:published_post)
    assert_difference("Comment.count", -2) do
      post.destroy!
    end
  end
end
