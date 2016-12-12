class Return < ActiveRecord::Base
	belongs_to :stock_item
	accepts_nested_attributes_for :stock_item
end
