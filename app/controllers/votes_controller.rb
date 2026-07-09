class VotesController < ApplicationController
  before_action :require_editor, except: [:index, :show, :cast]
  before_action :require_admin, only: [:destroy]
  before_action :set_vote, only: [:show, :edit, :update, :destroy, :cast, :close]

  def index
    @votes = Vote.includes(:vote_options).order(created_at: :desc)
  end

  def show
    @already_voted = @vote.voted_by?(current_user)
  end

  def new
    @vote = Vote.new
    3.times { @vote.vote_options.build }
  end

  def create
    @vote = Vote.new(vote_params)
    @vote.created_by = current_user

    if @vote.save
      redirect_to votes_path, notice: "Vote créé."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @vote.update(vote_params)
      redirect_to votes_path, notice: "Vote mis à jour."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @vote.destroy
    redirect_to votes_path, notice: "Vote supprimé."
  end

  def cast
    if @vote.ferme? || @vote.voted_by?(current_user)
      redirect_to vote_path(@vote), alert: "Vote impossible (déjà voté ou vote clôturé)."
      return
    end

    option = @vote.vote_options.find_by(id: params[:vote_option_id])
    if option && VoteCast.create(vote: @vote, vote_option: option, user: current_user)
      redirect_to vote_path(@vote), notice: "Ton vote a été pris en compte."
    else
      redirect_to vote_path(@vote), alert: "Impossible d'enregistrer ton vote."
    end
  end

  def close
    @vote.update(status: :ferme)
    redirect_to vote_path(@vote), notice: "Vote clôturé."
  end

  private

  def set_vote
    @vote = Vote.find(params[:id])
  end

  def vote_params
    params.require(:vote).permit(:title, :description, :deadline_at, vote_options_attributes: [:id, :label, :_destroy])
  end
end
