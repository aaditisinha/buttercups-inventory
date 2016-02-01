class Product < ActiveRecord::Base
	belongs_to :style
  has_many :stocks
  has_many :sizes, :through => :stocks
  has_many :colors, :through => :stocks
  has_many :stock_items
end
