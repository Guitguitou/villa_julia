class DocumentsController < ApplicationController
  before_action :require_editor, except: [:index, :show]
  before_action :require_admin, only: [:destroy]
  before_action :set_document, only: [:show, :edit, :update, :destroy]

  def index
    @category_filter = params[:category_id]
    @documents = Document.includes(:category, file_attachment: :blob).order(created_at: :desc)
    @documents = @documents.where(category_id: @category_filter) if @category_filter.present?
  end

  def show; end

  def new
    @document = Document.new(action_item_id: params[:action_item_id])
  end

  def create
    @document = Document.new(document_params)
    @document.uploaded_by = current_user

    if @document.save
      redirect_to after_save_path, notice: "Document ajouté."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @document.update(document_params)
      redirect_to documents_path, notice: "Document mis à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @document.destroy
    redirect_to documents_path, notice: "Document supprimé."
  end

  private

  def set_document
    @document = Document.find(params[:id])
  end

  def document_params
    params.require(:document).permit(:title, :description, :category_id, :action_item_id, :file)
  end

  # Retour vers l'action d'origine si le document y est rattaché, sinon la liste.
  def after_save_path
    @document.action_item_id? ? action_item_path(@document.action_item_id) : documents_path
  end
end
