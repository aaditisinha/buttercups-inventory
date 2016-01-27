class CreateProductTypes < ActiveRecord::Migration
  def change
    create_table :product_types do |t|
      t.string :name
      t.boolean :is_active,:default=>false

      t.timestamps
    end
  end
end
