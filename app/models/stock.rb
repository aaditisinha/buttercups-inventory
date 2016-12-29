class Stock < ActiveRecord::Base
    belongs_to :product
    belongs_to :size
    belongs_to :color


    def self.stock_items_generate_zero
        stock_all=Stock.all
        stock_all.each do |stock|
            stock.quantity_sold =0
            stock.quantity_inward =0
            stock.quantity_outward =0
            stock.quantity_return =0
            stock.quantity_exchange =0
            stock.quantity_giveaway =0
            stock.quantity_sample =0
            stock.quantity_damaged =0
            stock.save
        end
    end
  

    def total_stock_update_quantity
        self.quantity_damaged_new=self.quantity_damaged
        self.quantity_received_new=self.quantity_received
        self.quantity_sold_new=self.quantity_sold
        self.quantity_exchange_new=self.quantity_exchange
        self.quantity_return_new=self.quantity_return
        self.quantity_giveaway_new=self.quantity_giveaway
        self.quantity_sample_new=self.quantity_sample
        self.quantity_total_new=self.quantity_total
        self.save

        q_received=self.quantity_received+quantity_received_new
        q_sold=self.quantity_sold+quantity_sold_new
        q_exchange=self.quantity_exchange+quantity_exchange_new
        q_return=self.quantity_return+quantity_return_new
        q_giveaway=self.quantity_giveaway+quantity_giveaway_new
        q_sample=self.quantity_sample+quantity_sample_new
        q_damaged=self.quantity_damaged+quantity_damaged_new
        q_total_new=(0||q_received)-(0||q_sold)-(0||q_exchange)+(0||q_return)-(0||q_giveaway)-(0||q_sample)
        self.quantity_total_new=q_total

    end


    def self.quantity_update
        stock_all=Stock.all
        stock_all.each do |stock|
            stock.quantity_total=stock.quantity_inward
            stock.quantity_sold=stock.quantity_outward
            if stock.quantity_exchange.nil?
                stock.quantity_exchange=0
            end
            if stock.quantity_return.nil?
                stock.quantity_return=0
            end
            if stock.quantity_giveaway.nil?
                stock.quantity_giveaway=0
            end
            if stock.quantity_damaged.nil?
                stock.quantity_damaged=0
            end
            if stock.quantity_sample.nil?
                stock.quantity_sample=0
            end
            if stock.quantity_sold.nil?
                stock.quantity_sold=0
            end
            if stock.quantity_outward.nil?
                stock.quantity_outward=0
            end
            stock.save
        end
    end

    def self.stock_modify
        stock_all=Stock.all
        stock_all.each do |stock|
            if stock.type_old=="OLD"
                new_quatity=stock.quantity_inward.to_i
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size
                new_quatity.times do
                    s=StockItem.find_by_stock_id(stock.id)
                    if s
                        if  s.barcode_old!="#{style_part}#{color_part}#{size_part}"
                            s.barcode_old="#{style_part}#{color_part}#{size_part}"
                            s.inward=true
                            s.outward=false
                            s.sold=false
                            s.save
                        end
                    end
                end

                already_sold= stock.quantity_sold.to_i
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size

                already_sold.times do |n|
                    s=StockItem.find_by_stock_id(stock.id)


                    if s
                        if  s.barcode_old!="#{style_part}#{color_part}#{size_part}"
                            s.barcode_old="#{style_part}#{color_part}#{size_part}"
                            s.inward=true
                            s.outward=false
                            s.sold=false
                            s.save
                        end
                    end
                end

            end
        end
    end
     def self.stock_items_delete_specific(sid)
        stock=Stock.find_by_id(sid)
        stock_item=StockItem.where("stock_id=?",stock.id)
        stock_item.each do |s|
            s.delete
        end
    end


    def self.stock_items_generate_specific(sid)
        stock=Stock.find_by_id(sid)

        if stock.type_old=="OLD"
            new_quatity=stock.quantity_inward.to_i
            product=Product.where("id=?", stock.product_id).first
            style=Style.where("id=?",product.style_id).first
            color=Color.where("id=?", stock.color_id).first
            size=Size.where("id=?", stock.size_id).first
            product_acc=Product.where("id=?", stock.product_id).first.accessory_code
            style_part=style.style_code
            color_part= color.color_code
            size_part=size.buttercups_size
            new_quatity.times do
                s=StockItem.new
                s.stock_id=stock.id
                if style.product_type.name=="ACCESSORIES"
                    s.barcode_old="#{style_part}#{product_acc}"
                else
                    s.barcode_old="#{style_part}#{color_part}#{size_part}"
                end
                s.inward=true
                s.outward=false
                s.sold=false
                s.save
            end

            already_sold= stock.quantity_sold.to_i
            product=Product.where("id=?", stock.product_id).first
            style=Style.where("id=?",product.style_id).first
            color=Color.where("id=?", stock.color_id).first
            size=Size.where("id=?", stock.size_id).first
            product_acc=Product.where("id=?", stock.product_id).first.accessory_code
            style_part=style.style_code
            color_part= color.color_code
            size_part=size.buttercups_size

            already_sold.times do |n|

                s=StockItem.new
                s.stock_id=stock.id

                if style.product_type.name=="ACCESSORIES"
                    s.barcode_old="#{style_part}#{product_acc}"
                else
                    s.barcode_old="#{style_part}#{color_part}#{size_part}"
                end
                s.inward=false
                s.outward=false
                s.sold=true
                s.save
            end
        elsif  stock.type_old=="NEW"
            new_quatity=stock.quantity_received.to_i
            product=Product.where("id=?", stock.product_id).first
            style=Style.where("id=?",product.style_id).first
            color=Color.where("id=?", stock.color_id).first
            size=Size.where("id=?", stock.size_id).first
            product_acc=Product.where("id=?", stock.product_id).first.accessory_code
            style_part=style.style_code
            color_part= color.color_code
            size_part=size.buttercups_size
            new_quatity.times do |n|
                s=StockItem.new
                s.stock_id=stock.id
                if style.product_type.name=="ACCESSORIES"
                    s.barcode="#{style_part}#{product_acc}#{n+1}"
                else
                    if n>9
                    s.barcode="#{style_part}#{color_part}#{size_part}#{n+1}"
                    else
                         s.barcode="#{style_part}#{color_part}#{size_part}0#{n+1}"
                    end
                end
                s.inward=false
                s.sold=false
                s.inward=false
                s.outward=false
                s.save 
            end
        end

    end

    def self.stock_items_generate
        stock_all=Stock.all
        stock_all.each do |stock|
            if stock.type_old=="OLD"
                new_quatity=stock.quantity_inward.to_i
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size
                new_quatity.times do
                    s=StockItem.new
                    s.stock_id=stock.id
                    if style.product_type.name=="ACCESSORIES"
                        s.barcode_old="#{style_part}#{product_acc}"
                    else
                        s.barcode_old="#{style_part}#{color_part}#{size_part}"
                    end
                    s.inward=true
                    s.outward=false
                    s.sold=false
                    s.save
                end

                already_sold= stock.quantity_sold.to_i
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size

                already_sold.times do |n|

                    s=StockItem.new
                    s.stock_id=stock.id

                    if style.product_type.name=="ACCESSORIES"
                        s.barcode_old="#{style_part}#{product_acc}"
                    else
                        s.barcode_old="#{style_part}#{color_part}#{size_part}"
                    end
                    s.inward=false
                    s.outward=false
                    s.sold=true
                    s.save
                end
            elsif  stock.type_old=="NEW"
                new_quatity=stock.quantity_inward.to_i
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size
                new_quatity.times do |n|
                    s=StockItem.new
                    s.stock_id=stock.id
                    if style.product_type.name=="ACCESSORIES"
                        s.barcode="#{style_part}#{product_acc}#{n+1}"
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
        end
    end



    def self.stock_items_generate_new
        stock_all=Stock.all
        stock_all.each do |stock|
           if  stock.type_old=="NEW"
                new_quatity=stock.quantity_inward.to_i
                stock.quantity_total=stock.quantity_inward.to_i
                stock.save
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size
                new_quatity.times do |n|
                    s=StockItem.new
                    s.stock_id=stock.id
                    if style.product_type.name=="ACCESSORIES"
                        s.barcode="#{style_part}#{product_acc}#{n+1}"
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
        end
    end
    def self.stock_items_generate_new_extra
        stock_all=Stock.all
        stock_all.each do |stock|
           if  stock.type_old=="NEW" && stock.extra_quantity>0
                new_quatity=stock.extra_quantity.to_i
                offset=stock.quantity_received
                stock.quantity_received=stock.quantity_received+new_quatity
                stock.save
                stock.extra_quantity=0
                stock.save
                product=Product.where("id=?", stock.product_id).first
                style=Style.where("id=?",product.style_id).first
                color=Color.where("id=?", stock.color_id).first
                size=Size.where("id=?", stock.size_id).first
                product_acc=Product.where("id=?", stock.product_id).first.accessory_code
                style_part=style.style_code
                color_part= color.color_code
                size_part=size.buttercups_size
                new_quatity.times do |n|
                    s=StockItem.new
                    s.stock_id=stock.id
                    if style.product_type.name=="ACCESSORIES"
                        s.barcode="#{style_part}#{product_acc}#{offset+n+1}"
                    else
                        s.barcode="#{style_part}#{color_part}#{size_part}#{offset+n+1}"
                    end
                    s.inward=false
                    s.sold=false
                    s.inward=false
                    s.outward=false
                    s.save 
                end
            end
        end
    end

end
