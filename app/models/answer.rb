class Answer < ApplicationRecord
  belongs_to :question
  belongs_to :answered_by, class_name: "User"

  validates :body, presence: true

  after_create_commit :mark_question_as_answered

  private

  def mark_question_as_answered
    question.update(status: :repondue) if question.ouverte?
  end
end
