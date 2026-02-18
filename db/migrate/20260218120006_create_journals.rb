class CreateJournals < ActiveRecord::Migration[7.1]
  def change
    create_table :journals do |t|
      t.references :reading, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :mood_tag                          # 이모지 감정 태그 (😊, 😢, 🤔)
      t.text :user_memo                           # 자유 메모
      t.boolean :action_taken, default: false     # AI 제안 실행 여부
      t.jsonb :completed_actions, default: []     # 실행한 액션 리스트
      t.integer :satisfaction_score               # 1-5 만족도

      t.timestamps
    end

    add_index :journals, [:user_id, :created_at]
    add_index :journals, :mood_tag
  end
end
