class Color < ActiveRecord::Base
  has_many :products, :through => :stocks
end
