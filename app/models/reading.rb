class Reading < ApplicationRecord
  belongs_to :user
  belongs_to :spread
  has_many :reading_cards, -> { order(:position_index) }, dependent: :destroy
  has_many :cards, through: :reading_cards
  has_one :journal, dependent: :destroy

  # Enum
  enum :status, {
    pending: "pending",
    interpreting: "interpreting",
    completed: "completed",
    failed: "failed"
  }

  # Validations
  validates :user_question, presence: true, length: { maximum: 500 }
  validates :status, presence: true

  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :completed, -> { where(status: :completed) }
  scope :this_month, -> { where("created_at >= ?", Time.current.beginning_of_month) }

  # AI 해석 완료 여부
  def interpreted?
    completed? && ai_summary.present?
  end

  # 저널 작성 여부
  def journaled?
    journal.present?
  end

  # Action Items 파싱
  def action_items_list
    ai_action_items.is_a?(Array) ? ai_action_items : []
  end

  # 카드 요약 (예: "The Fool(정) + The Tower(역) + The Star(정)")
  def cards_summary
    reading_cards.includes(:card).map do |rc|
      direction = rc.is_reversed ? "역" : "정"
      "#{rc.card.name}(#{direction})"
    end.join(" + ")
  end
end
