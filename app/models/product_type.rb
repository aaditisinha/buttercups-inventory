class ProductType < ActiveRecord::Base
	has_many :styles
end
