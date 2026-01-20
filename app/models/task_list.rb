class TaskList < ApplicationRecord
  belongs_to :user
  has_many :tasks, dependent: :destroy

  validates :title, presence: true

  def tasks_count
    tasks.count
  end

  def completed_tasks_count
    tasks.where(completed: true).count
  end

  def pending_tasks_count
    tasks.where(completed: false).count
  end

  def completion_percentage
    return 0 if tasks_count.zero?
    (completed_tasks_count.to_f / tasks_count * 100).round
  end
end
