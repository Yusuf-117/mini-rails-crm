class CreateCompanies < ActiveRecord::Migration[8.1]
  def change
    create_table :companies do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name
      t.string :website
      t.string :industry
      t.string :phone

      t.timestamps
    end
  end
end
