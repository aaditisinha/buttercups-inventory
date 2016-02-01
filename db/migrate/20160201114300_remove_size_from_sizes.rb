class RemoveSizeFromSizes < ActiveRecord::Migration
  def change
    remove_column :sizes, :size, :integer
  end
end
