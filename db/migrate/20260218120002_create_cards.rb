class CreateCards < ActiveRecord::Migration[7.1]
  def change
    create_table :cards do |t|
      t.references :deck, null: false, foreign_key: true
      t.string :name, null: false
      t.string :slug, null: false
      t.string :image_url
      t.string :suit                          # major, wands, cups, swords, pentacles
      t.integer :number                       # 0-21 for Major, 1-14 for Minor
      t.string :archetype                     # The Fool, The Magician...
      t.jsonb :meanings, default: {}          # 정/역방향 키워드, 분야별 해석
      t.jsonb :keywords, default: []          # SEO 키워드
      t.text :description_upright
      t.text :description_reversed
      t.string :element                       # fire, water, air, earth
      t.string :planet                        # 행성 대응
      t.string :zodiac                        # 별자리 대응

      t.timestamps
    end

    add_index :cards, :slug, unique: true
    add_index :cards, :suit
    add_index :cards, [:deck_id, :suit, :number]
    add_index :cards, :meanings, using: :gin
  end
end
