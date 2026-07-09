class Category < ApplicationRecord
  has_many :action_items, dependent: :nullify
  has_many :documents, dependent: :nullify
  has_many :deadlines, dependent: :nullify
  has_many :budget_lines, dependent: :nullify

  validates :name, presence: true, uniqueness: true
end
