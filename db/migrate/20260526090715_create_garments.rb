class CreateGarments < ActiveRecord::Migration[8.1]
  def change
    create_table :garments do |t|
      t.string :name
      t.string :clothing_type
      t.string :color
      t.string :size
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
