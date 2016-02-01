class ExchangesController < ApplicationController
  before_action :set_exchange, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @exchanges = Exchange.all
    respond_with(@exchanges)
  end

  def show
    respond_with(@exchange)
  end

  def new
    @exchange = Exchange.new
    respond_with(@exchange)
  end

  def edit
  end

  def create
    @exchange = Exchange.new(exchange_params)
    @exchange.save
    respond_with(@exchange)
  end

  def update
    @exchange.update(exchange_params)
    respond_with(@exchange)
  end

  def destroy
    @exchange.destroy
    respond_with(@exchange)
  end

  private
    def set_exchange
      @exchange = Exchange.find(params[:id])
    end

    def exchange_params
      params.require(:exchange).permit(:order_code, :comments, :exchange_id)
    end
end
