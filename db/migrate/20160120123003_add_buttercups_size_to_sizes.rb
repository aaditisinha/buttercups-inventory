class AddButtercupsSizeToSizes < ActiveRecord::Migration
  def change
    add_column :sizes, :buttercups_size, :string
  end
end
