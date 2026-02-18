class CreateDecks < ActiveRecord::Migration[7.1]
  def change
    create_table :decks do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.string :art_style
      t.boolean :is_default, default: false

      t.timestamps
    end

    add_index :decks, :slug, unique: true
    add_index :decks, :is_default
  end
end
