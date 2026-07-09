class ActionItemsController < ApplicationController
  before_action :require_editor, except: [:index, :show]
  before_action :require_admin, only: [:destroy]
  before_action :set_action_item, only: [:show, :edit, :update, :destroy, :toggle_status]

  def index
    @status_filter = params[:status]
    @action_items = ActionItem.includes(:category, :assigned_to).recent_first
    @action_items = @action_items.where(status: @status_filter) if @status_filter.present?
  end

  def show; end

  def new
    @action_item = ActionItem.new
  end

  def create
    @action_item = ActionItem.new(action_item_params)
    @action_item.created_by = current_user

    if @action_item.save
      redirect_to action_items_path, notice: "Action créée."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @action_item.update(action_item_params)
      redirect_to action_items_path, notice: "Action mise à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @action_item.destroy
    redirect_to action_items_path, notice: "Action supprimée."
  end

  def toggle_status
    next_status = { "a_faire" => "en_cours", "en_cours" => "termine", "termine" => "a_faire" }[@action_item.status]
    @action_item.update(status: next_status)
    redirect_back fallback_location: action_items_path
  end

  private

  def set_action_item
    @action_item = ActionItem.find(params[:id])
  end

  def action_item_params
    params.require(:action_item).permit(:title, :description, :status, :priority, :due_date, :category_id, :assigned_to_id)
  end
end
