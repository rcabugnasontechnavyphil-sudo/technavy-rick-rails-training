Task.find_or_create_by!(title: "Update daily journal") do |task|
  task.description = "Add notes for today's exercises."
  task.status = "done"
  task.priority = "high"
  task.due_date = Date.current - 1.day
end

Task.find_or_create_by!(title: "Fix form layout spacing") do |task|
  task.description = "Check button alignment and input padding on mobile."
  task.status = "in_progress"
  task.priority = "high"
  task.due_date = Date.current
end

Task.find_or_create_by!(title: "Review pending test cases") do |task|
  task.description = "Double check empty title and status validation."
  task.status = "pending"
  task.priority = "medium"
  task.due_date = Date.current + 1.day
end
