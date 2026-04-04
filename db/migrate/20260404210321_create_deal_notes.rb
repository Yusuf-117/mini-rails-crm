class CreateDealNotes < ActiveRecord::Migration[8.1]
  def change
    create_table :deal_notes do |t|
      t.references :deal, null: false, foreign_key: true
      t.text :body

      t.timestamps
    end
  end
end
