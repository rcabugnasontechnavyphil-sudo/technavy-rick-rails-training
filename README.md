# TechNavy Rick Rails Training

My exercises and deliverables for the 10-day Ruby on Rails training plan.

## Files

- `day1/hello.rb`: Initial Ruby script and environment setup check
- `day2/task_tracker.rb`: Simple CLI task tracker using Ruby basics (input, output, loops, arrays, hashes, and methods)
- `day3/expense_report.rb`: Expense filter and summary script using Ruby enumerables (`select`, `map`, `reduce`, `any?`, `all?`)
- `day4/main.rb`: Object-oriented Tic Tac Toe game with `Board`, `Player`, `HumanPlayer`, `ComputerPlayer`, and `Game` classes
- `day5/advanced_ruby.rb`: Blocks, pattern matching, and recursion practice with RSpec tests in `day5/spec`
- `day6/task_manager`: Rails task manager app using PostgreSQL with `Task` CRUD scaffold and validations
- `day7/task_manager`: Styled Rails task manager with Tailwind CSS, status filters, quick status toggle, helpers, and view partials
- `day8/blog_app`: Rails blog app with `Post` and `Comment` associations, validations, eager loading, and Tailwind views

## How to run

```bash
ruby day1/hello.rb
ruby day2/task_tracker.rb
ruby day3/expense_report.rb
ruby day4/main.rb
rspec day5/spec --format documentation

# Day 6 Rails app
cd day6/task_manager
bundle exec rails db:prepare
bundle exec rails server

# Day 7 Rails + Tailwind app
cd day7/task_manager
bundle exec rails db:prepare
bundle exec rails tailwindcss:build
bundle exec rails server

# Day 8 Rails associations app
cd day8/blog_app
bundle exec rails db:prepare
bundle exec rails tailwindcss:build
bundle exec rails server
```
