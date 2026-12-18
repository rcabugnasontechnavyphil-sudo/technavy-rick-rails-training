ActiveRecord::Base.transaction do
  first_post = Post.find_or_create_by!(title: "Getting Started with Active Record Associations") do |post|
    post.author_name = "Rick Cabugnason"
    post.body = "In Rails, has_many and belongs_to let us link tables cleanly with foreign keys and display related records without manual SQL joins."
    post.published = true
  end

  if first_post.comments.empty?
    first_post.comments.create!(
      author_name: "Marlon Verzosa",
      body: "Good example! Make sure eager loading is used on the index page to avoid N+1 queries."
    )
    first_post.comments.create!(
      author_name: "Odilon Relucio",
      body: "Clean association setup with dependent destroy."
    )
  end

  second_post = Post.find_or_create_by!(title: "Why Migrations and schema.rb Must Stay in Sync") do |post|
    post.author_name = "Rick Cabugnason"
    post.body = "Always run migrations locally before committing so db/schema.rb reflects the latest table structure and foreign keys."
    post.published = true
  end

  if second_post.comments.empty?
    second_post.comments.create!(
      author_name: "Rick Cabugnason",
      body: "Added foreign key constraint from comments to posts."
    )
  end
end
