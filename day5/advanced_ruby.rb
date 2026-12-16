module AdvancedRuby
  def self.apply_to_items(items)
    return items.dup if !block_given?

    items.map { |item| yield(item) }
  end

  def self.describe_event(event)
    case event
    in { type: :created, title: String => title }
      "Created task: #{title}"
    in { type: :completed, title: String => title, minutes: Integer => minutes } if minutes >= 0
      "Completed #{title} in #{minutes} minutes"
    in { type: :reassigned, title: String => title, assignee: String => assignee }
      "Reassigned #{title} to #{assignee}"
    else
      "Unknown event"
    end
  end

  def self.factorial(number)
    raise ArgumentError, "Number cannot be negative" if number < 0
    return 1 if number <= 1

    number * factorial(number - 1)
  end

  def self.sum_nested_numbers(values)
    values.reduce(0) do |total, entry|
      if entry.is_a?(Array)
        total + sum_nested_numbers(entry)
      else
        total + entry
      end
    end
  end
end
