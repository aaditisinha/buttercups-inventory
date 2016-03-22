class AddExtraQuantityToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :extra_quantity, :integer,:default=>0
  end
end