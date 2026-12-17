Task.find_or_create_by!(title: "Set up PostgreSQL and Rails routes") do |task|
  task.description = "Verify database migrations and root route."
  task.status = "done"
  task.priority = "high"
  task.due_date = Date.current - 1.day
end

Task.find_or_create_by!(title: "Style homepage and form with Tailwind") do |task|
  task.description = "Build clean card layout, status filters, and styled form inputs."
  task.status = "in_progress"
  task.priority = "high"
  task.due_date = Date.current
end

Task.find_or_create_by!(title: "Write controller and helper tests") do |task|
  task.description = "Cover filtering, status toggling, and validation error handling."
  task.status = "pending"
  task.priority = "medium"
  task.due_date = Date.current + 1.day
end
