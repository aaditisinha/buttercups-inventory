class StocksController < ApplicationController
    before_action :set_stock, only: [:show, :edit, :update, :destroy]

    respond_to :html

    def index
        @stocks = Stock.all
        respond_with(@stocks)
    end

    def show
        respond_with(@stock)
    end

    def new
        @stock = Stock.new
        respond_with(@stock)
    end

    def edit
    end

    def create
        @stock = Stock.new(stock_params)
        if params[:stock][:type_old]=="OLD"
            new_quatity=params[:stock][:quantity_total].to_i

            product=Product.where("id=?", @stock.product_id).first
            style=Style.where("id=?",product.style_id).first
            color=Color.where("id=?", @stock.color_id).first
            size=Size.where("id=?", @stock.size_id).first
            style_part=style.style_code
            color_part= color.color_code
            size_part=size.buttercups_size
            new_quatity.times do

                s=StockItem.new
                s.stock_id=@stock.id
                if style.product_type.name="ACCESSORIES"
                    s.barcode_old="#{style_part}#{color_part}"
                else
                    s.barcode_old="#{style_part}#{color_part}#{size_part}"
                end
                s.inward=true
                s.outward=false
                s.sold=false
                s.save
            end

            already_sold= params[:stock][:quantity_sold].to_i
            product=Product.where("id=?", @stock.product_id).first
            style=Style.where("id=?",product.style_id).first
            color=Color.where("id=?", @stock.color_id).first
            size=Size.where("id=?", @stock.size_id).first
            style_part=style.style_code
            color_part= color.color_code
            size_part=size.buttercups_size

            already_sold.times do |n|

                s=StockItem.new
                s.stock_id=@stock.id

                if style.product_type.name="ACCESSORIES"
                    s.barcode_old="#{style_part}#{color_part}"
                else
                    s.barcode_old="#{style_part}#{color_part}#{size_part}"
                end
                s.inward=false
                s.outward=false
                s.sold=true
                s.save
            end
        elsif  params[:stock][:type_old]=="NEW"
            new_quatity=params[:stock][:quantity_total].to_i
            product=Product.where("id=?", @stock.product_id).first
            style=Style.where("id=?",product.style_id).first
            color=Color.where("id=?", @stock.color_id).first
            size=Size.where("id=?", @stock.size_id).first
            style_part=style.style_code
            color_part= color.color_code
            size_part=size.buttercups_size
            new_quatity.times do |n|
                s=StockItem.new
                s.stock_id=@stock.id
                if style.product_type.name="ACCESSORIES"
                    s.barcode="#{style_part}#{color_part}#{n+1}"
                else
                    s.barcode="#{style_part}#{color_part}#{size_part}#{n+1}"
                end
                s.inward=false
                s.sold=false
                s.inward=false
                s.outward=false
                s.save 
            end
        end
           @stock.save
        respond_with(@stock)
    end

    def update
        @stock.update(stock_params)
        respond_with(@stock)
    end

    def destroy
        @stock.destroy
        respond_with(@stock)
    end

    private
    def set_stock
        @stock = Stock.find(params[:id])
    end

    def stock_params
        params.require(:stock).permit(:product_id, :size_id, :color_id, :quantity_received, :quantity_total, :quantity_inward, :quantity_outward, :quantity_return, :quantity_exchange,:type_old,:barcode_old,:quantity_giveaway,:quantity_sample,:quantity_damaged,:quantity_sold,:extra_quantity ,:quantity_damaged ,:starting_quantity ,:physical_quantity,:book_quantity,:web_quantity)                 
    end
end
