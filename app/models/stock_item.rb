class StockItem < ActiveRecord::Base
	belongs_to :stock
	def self.search(search)
 
  	  where("barcode LIKE ? OR barcode_old  LIKE ?", "%#{search}%", "%#{search}%") 
 
end
end
