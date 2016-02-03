class CreateGiveaways < ActiveRecord::Migration
  def change
    create_table :giveaways do |t|
      t.string :giveaway_code
      t.string :name
      t.date :given_on

      t.timestamps
    end
  end
end
