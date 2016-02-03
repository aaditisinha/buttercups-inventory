class AddPackedOnToOrders < ActiveRecord::Migration
  def change
    add_column :orders, :packed_on, :date
  end
end
