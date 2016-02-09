class DamagesController < ApplicationController
  before_action :set_damage, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @damages = Damage.all
    respond_with(@damages)
  end

  def show
    respond_with(@damage)
  end

  def new
    @damage = Damage.new
    respond_with(@damage)
  end

  def edit
  end

  def create
    @damage = Damage.new(damage_params)
    @damage.save
    respond_with(@damage)
  end

  def update
    @damage.update(damage_params)
    respond_with(@damage)
  end

  def destroy
    @damage.destroy
    respond_with(@damage)
  end

  private
    def set_damage
      @damage = Damage.find(params[:id])
    end

    def damage_params
      params.require(:damage).permit(:damage_code, :reason, :given_on, :order_id, :stock_item_id)
    end
end
