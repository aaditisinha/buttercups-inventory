class CreateExchanges < ActiveRecord::Migration
  def change
    create_table :exchanges do |t|
      t.string :order_code
      t.text :comments
      t.integer :exchange_id

      t.timestamps
    end
  end
end
