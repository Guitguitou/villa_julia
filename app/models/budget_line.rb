class BudgetLine < ApplicationRecord
  belongs_to :category, optional: true

  enum :line_type, { depense: 0, recette: 1 }

  validates :label, presence: true
  validates :exercice, presence: true

  def ecart
    montant_reel - montant_prevu
  end

  def depassement?
    depense? && ecart.positive?
  end
end
