ActiveRecord::Base.transaction do
  first_post = Post.find_or_create_by!(title: "First week learning Rails") do |post|
    post.author_name = "Rick"
    post.body = "Spent the week learning Ruby basics, RSpec, and setting up Rails with PostgreSQL. Still getting used to the folder structure, but things are starting to click."
    post.published = true
  end

  if first_post.comments.empty?
    first_post.comments.create!(
      author_name: "Alex",
      body: "Nice progress! The Rails folder layout gets much easier once you build a couple of pages."
    )
    first_post.comments.create!(
      author_name: "Sam",
      body: "Keep it up!"
    )
  end

  second_post = Post.find_or_create_by!(title: "PostgreSQL setup notes on Windows") do |post|
    post.author_name = "Rick"
    post.body = "Finally got PostgreSQL running on port 5432 so migrations and tests run locally without issues."
    post.published = true
  end

  if second_post.comments.empty?
    second_post.comments.create!(
      author_name: "Jamie",
      body: "Ran into the same port issue on Windows last week, glad you got it working."
    )
  end
end
