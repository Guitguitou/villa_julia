class Vote < ApplicationRecord
  belongs_to :created_by, class_name: "User"
  has_many :vote_options, dependent: :destroy
  has_many :vote_casts, dependent: :destroy

  enum :status, { ouvert: 0, ferme: 1 }

  validates :title, presence: true
  accepts_nested_attributes_for :vote_options, reject_if: proc { |attrs| attrs["label"].blank? }, allow_destroy: true

  def voted_by?(user)
    vote_casts.exists?(user_id: user.id)
  end

  def results
    vote_options.map do |option|
      { option: option, count: vote_casts.where(vote_option_id: option.id).count }
    end
  end

  def total_votes
    vote_casts.count
  end
end
