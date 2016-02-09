class AddAccessoryCodeToProducts < ActiveRecord::Migration
  def change
    add_column :products, :accessory_code, :string
  end
end
