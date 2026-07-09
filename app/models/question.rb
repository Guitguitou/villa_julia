class Question < ApplicationRecord
  belongs_to :asked_by, class_name: "User"
  has_many :answers, dependent: :destroy

  enum :status, { ouverte: 0, repondue: 1, fermee: 2 }

  validates :title, presence: true
  validates :body, presence: true

  scope :recent_first, -> { order(created_at: :desc) }
end
