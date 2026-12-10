VALID_PRIORITIES = %w[low medium high].freeze

def show_menu
  puts "\n--- Task Tracker ---"
  puts "1. Add task"
  puts "2. List tasks"
  puts "3. Mark task as done"
  puts "4. Summary"
  puts "5. Exit"
  print "Select an option (1-5): "
end

def read_input(prompt)
  print prompt
  line = $stdin.gets
  return nil if line.nil?

  line.strip
end

def add_task(tasks)
  title = read_input("Task title: ")
  if title.nil? || title.empty?
    puts "Title can't be blank."
    return
  end

  priority = read_input("Priority (low, medium, or high; default medium): ")
  priority = "medium" if priority.nil? || priority.empty?
  priority = priority.downcase

  if !VALID_PRIORITIES.include?(priority)
    puts "Invalid priority, using 'medium'."
    priority = "medium"
  end

  tasks << { title: title, priority: priority, done: false }
  puts "Added: #{title} (#{priority})"
end

def list_tasks(tasks)
  if tasks.empty?
    puts "No tasks yet."
    return
  end

  puts ""
  tasks.each_with_index do |task, index|
    mark = task[:done] ? "[x]" : "[ ]"
    puts "#{index + 1}. #{mark} #{task[:title]} (#{task[:priority]})"
  end
end

def mark_done(tasks)
  if tasks.empty?
    puts "No tasks to update."
    return
  end

  list_tasks(tasks)
  input = read_input("Task number: ")
  if input.nil? || !input.match?(/\A\d+\z/)
    puts "Invalid task number."
    return
  end

  index = input.to_i - 1
  if index < 0 || index >= tasks.length
    puts "Task ##{input} not found."
    return
  end

  task = tasks[index]
  if task[:done]
    puts "Already marked as done."
  else
    task[:done] = true
    puts "Marked '#{task[:title]}' as done."
  end
end

def show_summary(tasks)
  total = tasks.length
  done_count = 0
  counts = { "low" => 0, "medium" => 0, "high" => 0 }

  tasks.each do |task|
    done_count += 1 if task[:done]
    counts[task[:priority]] += 1
  end

  pending_count = total - done_count

  puts "\nTotal: #{total} | Done: #{done_count} | Pending: #{pending_count}"
  puts "High: #{counts['high']}, Medium: #{counts['medium']}, Low: #{counts['low']}"
end

def main
  tasks = []

  loop do
    show_menu
    choice = $stdin.gets
    break if choice.nil?

    case choice.strip
    when "1"
      add_task(tasks)
    when "2"
      list_tasks(tasks)
    when "3"
      mark_done(tasks)
    when "4"
      show_summary(tasks)
    when "5"
      puts "Exiting."
      break
    else
      puts "Please enter a number from 1 to 5."
    end
  end
end

main if __FILE__ == $PROGRAM_NAME
