class Order < ActiveRecord::Base
	def self.search(search)
  	  where("order_code LIKE ?", "%#{search}%") 
	end
end
