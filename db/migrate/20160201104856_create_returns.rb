class CreateReturns < ActiveRecord::Migration
  def change
    create_table :returns do |t|
      t.string :order_code
      t.text :comments

      t.timestamps
    end
  end
end
