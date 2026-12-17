module TasksHelper
  STATUS_BADGE_CLASSES = {
    "pending" => "bg-amber-100 text-amber-800 border-amber-200",
    "in_progress" => "bg-sky-100 text-sky-800 border-sky-200",
    "done" => "bg-emerald-100 text-emerald-800 border-emerald-200"
  }.freeze

  PRIORITY_BADGE_CLASSES = {
    "low" => "bg-slate-100 text-slate-700",
    "medium" => "bg-indigo-100 text-indigo-700",
    "high" => "bg-rose-100 text-rose-700"
  }.freeze

  STATUS_LABELS = {
    "pending" => "Pending",
    "in_progress" => "In Progress",
    "done" => "Done"
  }.freeze

  def status_badge_classes(status)
    STATUS_BADGE_CLASSES.fetch(status, "bg-slate-100 text-slate-700 border-slate-200")
  end

  def priority_badge_classes(priority)
    PRIORITY_BADGE_CLASSES.fetch(priority, "bg-slate-100 text-slate-700")
  end

  def status_label(status)
    STATUS_LABELS.fetch(status, status.to_s.titleize)
  end

  def next_status_label(task)
    "Move to #{status_label(task.next_status)}"
  end

  def formatted_due_date(task)
    return "No due date" if task.due_date.nil?

    task.due_date.strftime("%b %d, %Y")
  end

  def due_date_classes(task)
    return "text-rose-600 font-medium" if task.overdue?

    "text-slate-500"
  end

  def filter_tab_classes(active)
    if active
      "px-3.5 py-1.5 rounded-lg text-sm font-medium bg-slate-900 text-white shadow-xs"
    else
      "px-3.5 py-1.5 rounded-lg text-sm font-medium text-slate-600 hover:bg-slate-100"
    end
  end

  def task_status_options
    Task::STATUSES.map { |status| [status_label(status), status] }
  end

  def task_priority_options
    Task::PRIORITIES.map { |priority| [priority.titleize, priority] }
  end
end
