class ApplicationController < ActionController::Base
  helper_method :current_user, :logged_in?

  before_action :require_login

  private

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def logged_in?
    current_user.present?
  end

  def require_login
    unless logged_in?
      redirect_to connexion_path, alert: "Merci de te connecter."
    end
  end

  def require_editor
    unless current_user&.can_edit?
      redirect_to root_path, alert: "Cette action est réservée au conseil syndical."
    end
  end

  def require_admin
    unless current_user&.can_delete?
      redirect_to root_path, alert: "La suppression est réservée à l'administrateur."
    end
  end
end
