class Size < ActiveRecord::Base
	 has_many :products, :through => :stocks
end
