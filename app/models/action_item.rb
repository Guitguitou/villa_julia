class ActionItem < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :assigned_to, class_name: "User", optional: true
  belongs_to :created_by, class_name: "User"

  enum :status, { a_faire: 0, en_cours: 1, termine: 2 }
  enum :priority, { basse: 0, normale: 1, haute: 2 }

  validates :title, presence: true

  scope :actives, -> { where.not(status: :termine) }
  scope :recent_first, -> { order(created_at: :desc) }

  def overdue?
    due_date.present? && due_date < Date.current && !termine?
  end
end
