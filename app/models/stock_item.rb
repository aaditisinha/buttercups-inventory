class StockItem < ActiveRecord::Base
	belongs_to :stock
	has_one :exchange
	has_one :damage
	has_one :return
	before_save :sold_update
	def self.search(search)
  	  where("barcode LIKE ? OR barcode_old  LIKE ?", "%#{search}%", "%#{search}%") 
	end

	def sold_update
	   	if self.outward==1
	   		self.sold=true
	   	end
	end

	def self.sold_update_all
		stock_all=StockItem.all.where("outward=?",true)
	   	stock_all.each do |s| 
	   		s.sold=true
	   		s.save
	   	end
	end

	def self.delete_all
		stock_all=StockItem.all
	   	stock_all.each do |s| 
	   		s.delete
	   	end
	end


	def self.sticky_inventory
		1000.times do 
			s=StockItem.new
	   		s.stock_id=440
	   		s.barcode_old="1002STKY"
	   		s.inward=true
	   		s.save
	   	end
	end

	def self.sticky_inventory_update
		m=StockItem.where("stock_id=? AND outward IS NULL" ,440)
		m.each do |s|
	   		s.outward=false
	   		s.save
	   	end
	end
	
	def daily_stock_update_quantity
	   	
	end


	def mothly_stock_update_quantity
	   	
	end

end
