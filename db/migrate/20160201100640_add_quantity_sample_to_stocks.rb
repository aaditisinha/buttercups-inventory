class AddQuantitySampleToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :quantity_sample, :integer
  end
end
