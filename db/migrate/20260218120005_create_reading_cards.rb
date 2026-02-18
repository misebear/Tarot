class CreateReadingCards < ActiveRecord::Migration[7.1]
  def change
    create_table :reading_cards do |t|
      t.references :reading, null: false, foreign_key: true
      t.references :card, null: false, foreign_key: true
      t.integer :position_index, null: false    # 스프레드 내 위치 (0-based)
      t.boolean :is_reversed, default: false    # 정방향/역방향
      t.string :position_name                    # "과거", "현재", "미래"
      t.string :position_meaning                 # 해당 위치의 의미

      t.timestamps
    end

    add_index :reading_cards, [:reading_id, :position_index], unique: true
  end
end
