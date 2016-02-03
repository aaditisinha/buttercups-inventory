class AddReturnedOnToReturns < ActiveRecord::Migration
  def change
    add_column :returns, :returned_on, :date
  end
end
