class AddQuantityDamagedToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :quantity_damaged, :integer
  end
end
