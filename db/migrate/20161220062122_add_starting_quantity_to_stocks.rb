class AddStartingQuantityToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :starting_quantity, :integer,:default=>0
    add_column :stocks, :physical_quantity, :integer,:default=>0
    add_column :stocks, :book_quantity, :integer,:default=>0
    add_column :stocks, :web_quantity, :integer,:default=>0
  end
end
