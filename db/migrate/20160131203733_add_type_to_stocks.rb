class AddTypeToStocks < ActiveRecord::Migration
  def change
    add_column :stocks, :type_old, :string
  end
end
