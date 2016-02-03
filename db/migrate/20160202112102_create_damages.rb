class CreateDamages < ActiveRecord::Migration
  def change
    create_table :damages do |t|
      t.string :damage_code
      t.text :reason
      t.date :given_on
      t.integer :order_id
      t.integer :stock_item_id

      t.timestamps
    end
  end
end
