class StockItemsController < ApplicationController
  before_action :set_stock_item, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def return_order
    if params[:ordercode]
      o=Order.where("order_code=?",params[:ordercode]).first
      @stock_items = StockItem.where("sold=? AND order_id=?",true,o.order_code)
    end

  end

  def index
    @stock_items = StockItem.all
    respond_with(@stock_items)
  end

  def show
    respond_with(@stock_item)
  end

  def new
    @stock_item = StockItem.new
    respond_with(@stock_item)
  end

  def edit
  end

  def create
    @stock_item = StockItem.new(stock_item_params)
    @stock_item.save
    # respond_with(@stock_item)
  end

  def update
    @stock_item.update(stock_item_params)
    respond_with(@stock_item)
  end

  def destroy
    @stock_item.destroy
    respond_with(@stock_item)
  end
  def inward_item
    if params[:search]
    @stock_items = StockItem.search(params[:search]).where("inward=?",false)
    else
    end
  end
  def outward_item
    if params[:search]
      @stock_items = StockItem.search(params[:search]).where("inward=?",true).where("outward=?",false)
     else
    end
  end

  private
    def set_stock_item
      @stock_item = StockItem.find(params[:id])
    end

    def stock_item_params
      params.require(:stock_item).permit(:barcode, :old_serial, :stock_id, :inward, :outward, :order_id, :return_id, :exchange_id)
    end
end
