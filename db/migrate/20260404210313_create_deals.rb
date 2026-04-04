class CreateDeals < ActiveRecord::Migration[8.1]
  def change
    create_table :deals do |t|
      t.references :user, null: false, foreign_key: true
      t.references :company, null: false, foreign_key: true
      t.references :contact, null: false, foreign_key: true
      t.string :title
      t.decimal :value
      t.integer :stage
      t.date :expected_close_on
      t.date :follow_up_on

      t.timestamps
    end
  end
end
