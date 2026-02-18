class Journal < ApplicationRecord
  belongs_to :reading
  belongs_to :user

  # Mood tag emojis
  MOOD_TAGS = {
    "😊" => "happy",
    "😢" => "sad",
    "🤔" => "thinking",
    "😌" => "relieved",
    "😤" => "frustrated",
    "🥰" => "loved",
    "😰" => "anxious",
    "✨" => "inspired",
    "💪" => "motivated",
    "🙏" => "grateful"
  }.freeze

  # Validations
  validates :mood_tag, presence: true
  validates :satisfaction_score, numericality: {
    only_integer: true,
    greater_than_or_equal_to: 1,
    less_than_or_equal_to: 5,
    allow_nil: true
  }
  validates :reading_id, uniqueness: { scope: :user_id,
    message: "이미 이 리딩에 대한 저널이 있습니다" }

  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :by_mood, ->(mood) { where(mood_tag: mood) }
  scope :with_action, -> { where(action_taken: true) }
  scope :this_month, -> { where("created_at >= ?", Time.current.beginning_of_month) }

  # 액션 이행률
  def self.action_completion_rate
    return 0 if count.zero?
    (with_action.count.to_f / count * 100).round(1)
  end

  # 감정 분포 (최근 N개)
  def self.mood_distribution(limit = 30)
    recent.limit(limit)
          .group(:mood_tag)
          .count
          .sort_by { |_, v| -v }
  end

  # 무드 라벨
  def mood_label
    MOOD_TAGS[mood_tag] || "unknown"
  end
end
