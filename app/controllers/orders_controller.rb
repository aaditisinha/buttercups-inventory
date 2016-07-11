class OrdersController < ApplicationController
  before_action :set_order, only: [:show, :edit, :update, :destroy]

  respond_to :html

  def index
    @orders=[]
    @start_date=Date.today-7.day
    @end_date=Date.today

    if (params[:search])
    @orders = Order.search(params[:search])
  else
    @orders = Order.where("order_placed_on>=? AND order_placed_on<=?", @start_date,@end_date).order('order_placed_on').order('order_code')
  end
    respond_with(@orders)
  end
     def all_order_monthly_separation
        authorize! :all_order_monthly_separation, Order
        if  (params[:month] && params[:year])
            if  (params[:month]=="JAN" && params[:year]=="2015")
                @start_date=Date.new(2015,1,1)
                @end_date=Date.new(2015,1,31)
            elsif  (params[:month]=="FEB" && params[:year]=="2015")
                @start_date=Date.new(2015,2,1)
                @end_date=Date.new(2015,2,28)
            elsif  (params[:month]=="MAR" && params[:year]=="2015")
                @start_date=Date.new(2015,3,1)
                @end_date=Date.new(2015,3,31)
            elsif  (params[:month]=="APR" && params[:year]=="2015")
                @start_date=Date.new(2015,4,1)
                @end_date=Date.new(2015,4,30)
            elsif  (params[:month]=="MAY" && params[:year]=="2015")
                @start_date=Date.new(2015,5,1)
                @end_date=Date.new(2015,5,31)
            elsif  (params[:month]=="JUN" && params[:year]=="2015")
                @start_date=Date.new(2015,6,1)
                @end_date=Date.new(2015,6,30)
            elsif  (params[:month]=="JUL" && params[:year]=="2015")
                @start_date=Date.new(2015,7,1)
                @end_date=Date.new(2015,7,31)
            elsif  (params[:month]=="AUG" && params[:year]=="2015")
                @start_date=Date.new(2015,8,1)
                @end_date=Date.new(2015,8,31)
            elsif  (params[:month]=="SEP" && params[:year]=="2015")
                @start_date=Date.new(2015,9,1)
                @end_date=Date.new(2015,9,30)
            elsif  (params[:month]=="OCT" && params[:year]=="2015")
                @start_date=Date.new(2015,10,1)
                @end_date=Date.new(2015,10,31)
            elsif  (params[:month]=="NOV" && params[:year]=="2015")
                @start_date=Date.new(2015,11,1)
                @end_date=Date.new(2015,11,30)
            elsif  (params[:month]=="DEC" && params[:year]=="2015")
                @start_date=Date.new(2015,12,1)
                @end_date=Date.new(2015,12,31)
            elsif  (params[:month]=="JAN" && params[:year]=="2016")
                @start_date=Date.new(2016,1,1)
                @end_date=Date.new(2016,1,31)
            elsif  (params[:month]=="FEB" && params[:year]=="2016")
                @start_date=Date.new(2016,2,1)
                @end_date=Date.new(2016,2,29)
            elsif  (params[:month]=="MAR" && params[:year]=="2016")
                @start_date=Date.new(2016,3,1)
                @end_date=Date.new(2016,3,31)
            elsif  (params[:month]=="APR" && params[:year]=="2016")
                @start_date=Date.new(2016,4,1)
                @end_date=Date.new(2016,4,30)
            elsif  (params[:month]=="MAY" && params[:year]=="2016")
                @start_date=Date.new(2016,5,1)
                @end_date=Date.new(2016,5,31)
            elsif  (params[:month]=="JUN" && params[:year]=="2016")
                @start_date=Date.new(2016,6,1)
                @end_date=Date.new(2016,6,30)
            elsif  (params[:month]=="JUL" && params[:year]=="2016")
                @start_date=Date.new(2016,7,1)
                @end_date=Date.new(2016,7,31)
            elsif  (params[:month]=="AUG" && params[:year]=="2016")
                @start_date=Date.new(2016,8,1)
                @end_date=Date.new(2016,8,31)
            elsif  (params[:month]=="SEP" && params[:year]=="2016")
                @start_date=Date.new(2016,9,1)
                @end_date=Date.new(2016,9,31)
            elsif  (params[:month]=="OCT" && params[:year]=="2016")
                @start_date=Date.new(2016,10,1)
                @end_date=Date.new(2016,10,31)
            elsif  (params[:month]=="NOV" && params[:year]=="2016")
                @start_date=Date.new(2016,11,1)
                @end_date=Date.new(2016,11,30)
            elsif  (params[:month]=="DEC" && params[:year]=="2016")
                @start_date=Date.new(2016,12,1)
                @end_date=Date.new(2016,12,31)
            end
        end



        @orders = Order.where("order_placed_on>=? AND order_placed_on<=?", @start_date,@end_date).order('order_placed_on DESC ')
     
    end

  def show
    respond_with(@order)
  end

  def new
    @order = Order.new
    respond_with(@order)
  end

  def edit
  end

  def create
    @order = Order.new(order_params)
    @order.save
    respond_with(@order)
  end

  def update
    @order.update(order_params)
    respond_with(@order)
  end

  def destroy
    @order.destroy
    respond_with(@order)
  end

  private
    def set_order
      @order = Order.find(params[:id])
    end

    def order_params
      params.require(:order).permit(:order_code,:order_placed_on,:dispatched_on,:packed_on)
    end
end
