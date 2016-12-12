class AddReturnTypeToReturns < ActiveRecord::Migration
  def change
    add_column :returns, :return_type, :string
  end
end
