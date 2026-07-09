class VoteOption < ApplicationRecord
  belongs_to :vote
  has_many :vote_casts, dependent: :destroy

  validates :label, presence: true
end
