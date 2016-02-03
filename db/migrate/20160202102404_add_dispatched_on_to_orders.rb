class AddDispatchedOnToOrders < ActiveRecord::Migration
  def change
    add_column :orders, :dispatched_on, :date
  end
end
