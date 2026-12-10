EXPENSES = [
  { item: "Cloud hosting", category: "infrastructure", amount: 1450.0, approved: true },
  { item: "Domain renewal", category: "infrastructure", amount: 850.0, approved: true },
  { item: "Team lunch", category: "office", amount: 2200.0, approved: false },
  { item: "Monitor stand", category: "hardware", amount: 1800.0, approved: true },
  { item: "Notebook set", category: "office", amount: 320.0, approved: true },
  { item: "Mechanical keyboard", category: "hardware", amount: 3500.0, approved: false }
].freeze

def approved_expenses(expenses)
  expenses.select { |entry| entry[:approved] }
end

def format_expense_lines(expenses)
  expenses.map do |entry|
    status = entry[:approved] ? "approved" : "pending"
    format("%s (%s): PHP %.2f [%s]", entry[:item], entry[:category], entry[:amount], status)
  end
end

def total_amount(expenses)
  expenses.reduce(0.0) { |sum, entry| sum + entry[:amount] }
end

def totals_by_category(expenses)
  expenses.reduce(Hash.new(0.0)) do |totals, entry|
    totals[entry[:category]] += entry[:amount]
    totals
  end
end

def any_over_limit?(expenses, limit)
  expenses.any? { |entry| entry[:amount] > limit }
end

def all_approved?(expenses)
  expenses.all? { |entry| entry[:approved] }
end

def print_report(expenses, budget_limit = 2000.0)
  approved = approved_expenses(expenses)

  puts "All Expenses"
  format_expense_lines(expenses).each { |line| puts "  #{line}" }

  puts "\nApproved Expenses Only"
  format_expense_lines(approved).each { |line| puts "  #{line}" }

  puts "\nTotals by Category (All)"
  totals_by_category(expenses).each do |category, amount|
    puts format("  %s: PHP %.2f", category, amount)
  end

  puts format("\nTotal (all):      PHP %.2f", total_amount(expenses))
  puts format("Total (approved): PHP %.2f", total_amount(approved))
  puts "Any expense over PHP #{budget_limit}: #{any_over_limit?(expenses, budget_limit)}"
  puts "All expenses approved: #{all_approved?(expenses)}"
end

print_report(EXPENSES) if __FILE__ == $PROGRAM_NAME
