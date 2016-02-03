class ReturnsController < ApplicationController
  before_action :set_return, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @returns = Return.all
    respond_with(@returns)
  end

  def show
    respond_with(@return)
  end

  def new
    @return = Return.new
    respond_with(@return)
  end

  def edit
  end

  def create
    @return = Return.new(return_params)
    @return.save
    respond_with(@return)
  end

  def update
    @return.update(return_params)
    respond_with(@return)
  end

  def destroy
    @return.destroy
    respond_with(@return)
  end

  private
    def set_return
      @return = Return.find(params[:id])
    end

    def return_params
      params.require(:return).permit(:order_code, :comments,:returned_on)
    end
end
