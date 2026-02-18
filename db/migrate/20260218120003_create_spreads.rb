class CreateSpreads < ActiveRecord::Migration[7.1]
  def change
    create_table :spreads do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.integer :card_count, null: false      # 1, 3, 5, 10...
      t.jsonb :positions, default: []         # [{index: 0, name: "Past", meaning: "..."}]
      t.string :category                      # general, love, career, finance
      t.boolean :is_premium, default: false
      t.integer :display_order, default: 0

      t.timestamps
    end

    add_index :spreads, :slug, unique: true
    add_index :spreads, :category
    add_index :spreads, :is_premium
  end
end
