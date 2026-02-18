class CreateReadings < ActiveRecord::Migration[7.1]
  def change
    create_table :readings do |t|
      t.references :user, null: false, foreign_key: true
      t.references :spread, null: false, foreign_key: true
      t.text :user_question, null: false
      t.text :ai_summary                        # AI 핵심 요약 (2문장)
      t.text :ai_detailed                       # AI 상세 해석 (마크다운)
      t.jsonb :ai_action_items, default: []     # Action Item 3가지
      t.text :ai_comfort_message                # 위로의 한마디
      t.string :status, default: "pending", null: false
      t.jsonb :metadata, default: {}
      t.string :language, default: "ko"         # 다국어 지원

      t.timestamps
    end

    add_index :readings, :status
    add_index :readings, [:user_id, :created_at]
    add_index :readings, :language
  end
end
