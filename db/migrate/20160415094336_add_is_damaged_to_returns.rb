class AddIsDamagedToReturns < ActiveRecord::Migration
  def change
    add_column :returns, :is_damaged, :boolean,:default=>false
    add_column :returns, :is_exchanged, :boolean,:default=>false
    add_column :returns, :iexchange_stock_item, :integer
  end
end
