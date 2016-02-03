class CreateSamples < ActiveRecord::Migration
  def change
    create_table :samples do |t|
      t.string :sample_code
      t.string :place
      t.text :reason
      t.date :given_on
      t.integer :stock_item_id

      t.timestamps
    end
  end
end
