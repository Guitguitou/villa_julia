class Deadline < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :document, optional: true
  belongs_to :created_by, class_name: "User"

  enum :deadline_type, { contrat: 0, assurance: 1, assemblee_generale: 2, garantie: 3, autre: 4 }

  validates :title, presence: true
  validates :date, presence: true

  scope :upcoming, -> { where("date >= ?", Date.current).order(:date) }
  scope :past, -> { where("date < ?", Date.current).order(date: :desc) }

  def days_left
    (date - Date.current).to_i
  end

  def urgent?
    days_left.between?(0, 14)
  end
end
