class CreateStyles < ActiveRecord::Migration
  def change
    create_table :styles do |t|
      t.string :style_code
      t.string :name
      t.string :product_type_id

      t.timestamps
    end
  end
end
