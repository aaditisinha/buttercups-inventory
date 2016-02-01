class StockItem < ActiveRecord::Base
	belongs_to :stock
	def self.search(search)
  if search
    find(:all, :conditions => ['barcode LIKE ? OR barcode_old  LIKE ?', "%#{search}%","%#{search}%"])
  else
   
  end
end
end
