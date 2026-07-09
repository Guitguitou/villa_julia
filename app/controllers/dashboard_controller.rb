class DashboardController < ApplicationController
  def index
    @open_actions = ActionItem.actives.recent_first.limit(5)
    @upcoming_deadlines = Deadline.upcoming.limit(5)
    @open_questions = Question.where(status: [:ouverte]).recent_first.limit(5)
    @recent_documents = Document.order(created_at: :desc).limit(5)
    @open_votes = Vote.ouvert.order(created_at: :desc).limit(3)

    @stats = {
      actions_en_cours: ActionItem.where(status: :en_cours).count,
      actions_a_faire: ActionItem.where(status: :a_faire).count,
      echeances_urgentes: Deadline.upcoming.select(&:urgent?).count,
      questions_ouvertes: Question.where(status: :ouverte).count
    }
  end
end
