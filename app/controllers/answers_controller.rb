class AnswersController < ApplicationController
  before_action :require_editor

  def create
    @question = Question.find(params[:question_id])
    @answer = @question.answers.new(answer_params)
    @answer.answered_by = current_user

    if @answer.save
      redirect_to question_path(@question), notice: "Réponse envoyée."
    else
      redirect_to question_path(@question), alert: "La réponse ne peut pas être vide."
    end
  end

  private

  def answer_params
    params.require(:answer).permit(:body)
  end
end
