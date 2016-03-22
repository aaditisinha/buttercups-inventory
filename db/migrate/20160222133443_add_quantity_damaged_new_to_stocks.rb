class AddQuantityDamagedNewToStocks < ActiveRecord::Migration
  def change
    	add_column :stocks, :quantity_damaged_new, :integer,:default=>0
     	add_column :stocks, :quantity_received_new,:integer,:default=>0
        add_column :stocks, :quantity_sold_new,:integer,:default=>0
        add_column :stocks, :quantity_exchange_new,:integer,:default=>0
        add_column :stocks, :quantity_return_new,:integer,:default=>0
        add_column :stocks, :quantity_giveaway_new,:integer,:default=>0
        add_column :stocks, :quantity_sample_new,:integer,:default=>0
        add_column :stocks, :quantity_total_new,:integer,:default=>0
  end
end
