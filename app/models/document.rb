class Document < ApplicationRecord
  belongs_to :category, optional: true
  belongs_to :action_item, optional: true
  belongs_to :uploaded_by, class_name: "User"
  has_one_attached :file
  has_many :deadlines, dependent: :nullify

  validates :title, presence: true
end
