class UsersController < ApplicationController
  before_action :require_editor, except: [:index]
  before_action :require_admin, only: [:destroy]
  before_action :set_user, only: [:edit, :update, :destroy]

  def index
    @conseil_syndical = User.where(role: [:admin, :conseil_syndical]).order(:name)
    @coproprietaires = User.coproprietaire.order(:name)
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)

    if @user.save
      redirect_to users_path, notice: "Membre ajouté."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    attrs = user_params
    attrs = attrs.except(:password, :password_confirmation) if attrs[:password].blank?

    if @user.update(attrs)
      redirect_to users_path, notice: "Membre mis à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @user == current_user
      redirect_to users_path, alert: "Tu ne peux pas te supprimer toi-même."
    else
      @user.destroy
      redirect_to users_path, notice: "Membre supprimé."
    end
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    permitted = params.require(:user).permit(:name, :email, :role, :lot_number, :phone, :password, :password_confirmation)
    # Le rôle admin ne se gère pas via l'interface : on ne rétrograde jamais un
    # admin, et personne ne peut s'attribuer ce rôle par le formulaire.
    permitted.delete(:role) if @user&.admin?
    permitted[:role] = @user&.role if permitted[:role] == "admin" && !current_user.can_delete?
    permitted
  end
end
