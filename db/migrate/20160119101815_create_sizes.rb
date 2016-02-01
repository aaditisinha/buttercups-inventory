class CreateSizes < ActiveRecord::Migration
  def change
    create_table :sizes do |t|
      t.string :product_type_id
 
      t.timestamps
    end
  end
end
