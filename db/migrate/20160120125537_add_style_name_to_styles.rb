class AddStyleNameToStyles < ActiveRecord::Migration
  def change
    add_column :styles, :style_name, :string
  end
end
