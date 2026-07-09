class QuestionsController < ApplicationController
  before_action :set_question, only: [:show, :close]
  before_action :require_editor, only: [:close]

  def index
    @status_filter = params[:status]
    @questions = Question.includes(:asked_by, :answers).recent_first
    @questions = @questions.where(status: @status_filter) if @status_filter.present?
  end

  def show
    @answer = Answer.new
  end

  def new
    @question = Question.new
  end

  def create
    @question = Question.new(question_params)
    @question.asked_by = current_user

    if @question.save
      redirect_to questions_path, notice: "Ta question a été envoyée au conseil syndical."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def close
    @question.update(status: :fermee)
    redirect_to question_path(@question), notice: "Question clôturée."
  end

  private

  def set_question
    @question = Question.find(params[:id])
  end

  def question_params
    params.require(:question).permit(:title, :body)
  end
end
