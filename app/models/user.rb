class User < ApplicationRecord
  has_secure_password

  enum :role, { conseil_syndical: 0, coproprietaire: 1, admin: 2 }

  has_many :action_items_created, class_name: "ActionItem", foreign_key: :created_by_id, dependent: :nullify
  has_many :action_items_assigned, class_name: "ActionItem", foreign_key: :assigned_to_id, dependent: :nullify
  has_many :documents_uploaded, class_name: "Document", foreign_key: :uploaded_by_id, dependent: :destroy
  has_many :questions_asked, class_name: "Question", foreign_key: :asked_by_id, dependent: :destroy
  has_many :answers_given, class_name: "Answer", foreign_key: :answered_by_id, dependent: :destroy
  has_many :votes_created, class_name: "Vote", foreign_key: :created_by_id, dependent: :destroy
  has_many :vote_casts, dependent: :destroy

  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :name, presence: true

  # Le conseil syndical peut créer/modifier ; seul l'admin peut supprimer.
  def can_edit?
    admin? || conseil_syndical?
  end

  def can_delete?
    admin?
  end

  def initials
    name.to_s.split.map { |part| part[0] }.join.upcase.first(2)
  end
end
