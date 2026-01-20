class Task < ApplicationRecord
  belongs_to :task_list

  PRIORITIES = {
    low: 0,
    medium: 1,
    high: 2
  }.freeze

  validates :title, presence: true
  validates :priority, inclusion: { in: PRIORITIES.values }

  scope :completed, -> { where(completed: true) }
  scope :pending, -> { where(completed: false) }
  scope :high_priority, -> { where(priority: PRIORITIES[:high]) }
  scope :medium_priority, -> { where(priority: PRIORITIES[:medium]) }
  scope :low_priority, -> { where(priority: PRIORITIES[:low]) }
  scope :overdue, -> { pending.where("due_date < ?", Date.current) }
  scope :due_today, -> { where(due_date: Date.current) }
  scope :due_this_week, -> { where(due_date: Date.current..Date.current.end_of_week) }
  scope :ordered, -> { order(:position) }
  scope :by_priority, -> { order(priority: :desc) }
  scope :by_due_date, -> { order(:due_date) }

  def complete!
    update(completed: true)
  end

  def uncomplete!
    update(completed: false)
  end

  def toggle_completion!
    update(completed: !completed)
  end

  def overdue?
    due_date.present? && due_date < Date.current && !completed
  end

  def due_today?
    due_date == Date.current
  end
end
