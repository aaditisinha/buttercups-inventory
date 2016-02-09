class GiveawaysController < ApplicationController
  before_action :set_giveaway, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @giveaways = Giveaway.all
    respond_with(@giveaways)
  end

  def show
    respond_with(@giveaway)
  end

  def new
    @giveaway = Giveaway.new
    respond_with(@giveaway)
  end

  def edit
  end

  def create
    @giveaway = Giveaway.new(giveaway_params)
    @giveaway.save
    respond_with(@giveaway)
  end

  def update
    @giveaway.update(giveaway_params)
    respond_with(@giveaway)
  end

  def destroy
    @giveaway.destroy
    respond_with(@giveaway)
  end

  private
    def set_giveaway
      @giveaway = Giveaway.find(params[:id])
    end

    def giveaway_params
      params.require(:giveaway).permit(:giveaway_code, :name, :given_on)
    end
end
