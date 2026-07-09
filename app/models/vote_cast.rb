class VoteCast < ApplicationRecord
  belongs_to :vote
  belongs_to :vote_option
  belongs_to :user

  validates :user_id, uniqueness: { scope: :vote_id, message: "a déjà voté" }
end
