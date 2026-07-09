class BudgetLinesController < ApplicationController
  before_action :require_editor, except: [:index]
  before_action :require_admin, only: [:destroy]
  before_action :set_budget_line, only: [:edit, :update, :destroy]

  def index
    @exercice = (params[:exercice] || Date.current.year).to_i
    @budget_lines = BudgetLine.includes(:category).where(exercice: @exercice).order(:line_type, :label)
    @exercices = BudgetLine.distinct.order(exercice: :desc).pluck(:exercice)
    @exercices = [Date.current.year] if @exercices.empty?

    @total_prevu_depenses = @budget_lines.depense.sum(:montant_prevu)
    @total_reel_depenses = @budget_lines.depense.sum(:montant_reel)
    @total_prevu_recettes = @budget_lines.recette.sum(:montant_prevu)
    @total_reel_recettes = @budget_lines.recette.sum(:montant_reel)
  end

  def new
    @budget_line = BudgetLine.new(exercice: Date.current.year)
  end

  def create
    @budget_line = BudgetLine.new(budget_line_params)

    if @budget_line.save
      redirect_to budget_lines_path(exercice: @budget_line.exercice), notice: "Ligne budgétaire ajoutée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @budget_line.update(budget_line_params)
      redirect_to budget_lines_path(exercice: @budget_line.exercice), notice: "Ligne budgétaire mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    exercice = @budget_line.exercice
    @budget_line.destroy
    redirect_to budget_lines_path(exercice: exercice), notice: "Ligne supprimée."
  end

  private

  def set_budget_line
    @budget_line = BudgetLine.find(params[:id])
  end

  def budget_line_params
    params.require(:budget_line).permit(:label, :category_id, :exercice, :montant_prevu, :montant_reel, :line_type)
  end
end
