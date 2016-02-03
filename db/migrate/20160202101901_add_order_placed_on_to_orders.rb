class AddOrderPlacedOnToOrders < ActiveRecord::Migration
  def change
    add_column :orders, :order_placed_on, :date
  end
end
