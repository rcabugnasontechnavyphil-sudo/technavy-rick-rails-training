class Task < ApplicationRecord
  STATUSES = %w[pending in_progress done].freeze
  PRIORITIES = %w[low medium high].freeze
  NEXT_STATUS = {
    "pending" => "in_progress",
    "in_progress" => "done",
    "done" => "pending"
  }.freeze

  validates :title, presence: true, length: { maximum: 120 }
  validates :status, inclusion: { in: STATUSES }
  validates :priority, inclusion: { in: PRIORITIES }

  scope :ordered, -> { order(due_date: :asc, created_at: :desc) }
  scope :by_status, ->(status) { where(status: status) }

  def next_status
    NEXT_STATUS.fetch(status, "pending")
  end

  def cycle_status!
    update!(status: next_status)
  end

  def overdue?
    due_date.present? && due_date < Date.current && status != "done"
  end
end
