class DeadlinesController < ApplicationController
  before_action :require_editor, except: [:index, :show]
  before_action :require_admin, only: [:destroy]
  before_action :set_deadline, only: [:show, :edit, :update, :destroy]

  def index
    @upcoming = Deadline.upcoming.includes(:category, :document)
    @past = Deadline.past.includes(:category, :document).limit(20)
  end

  def show; end

  def new
    @deadline = Deadline.new
  end

  def create
    @deadline = Deadline.new(deadline_params)
    @deadline.created_by = current_user

    if @deadline.save
      redirect_to deadlines_path, notice: "Échéance ajoutée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @deadline.update(deadline_params)
      redirect_to deadlines_path, notice: "Échéance mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @deadline.destroy
    redirect_to deadlines_path, notice: "Échéance supprimée."
  end

  private

  def set_deadline
    @deadline = Deadline.find(params[:id])
  end

  def deadline_params
    params.require(:deadline).permit(:title, :description, :date, :deadline_type, :recurring, :category_id, :document_id)
  end
end
