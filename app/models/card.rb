class Card < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  # Associations
  belongs_to :deck
  has_many :reading_cards, dependent: :destroy
  has_many :readings, through: :reading_cards

  # Validations
  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
  validates :suit, inclusion: { in: %w[major wands cups swords pentacles], allow_nil: true }

  # Scopes
  scope :major_arcana, -> { where(suit: "major") }
  scope :minor_arcana, -> { where.not(suit: "major") }
  scope :by_suit, ->(suit) { where(suit: suit) }
  scope :by_number, -> { order(:number) }

  # 정방향 키워드
  def upright_keywords
    meanings.dig("upright", "keywords") || []
  end

  # 역방향 키워드
  def reversed_keywords
    meanings.dig("reversed", "keywords") || []
  end

  # 분야별 해석 (love, career, money, health)
  def meaning_for(area, reversed: false)
    direction = reversed ? "reversed" : "upright"
    meanings.dig(direction, area.to_s)
  end

  # 카드 이름 (한국어 포함)
  def display_name
    archetype.present? ? "#{name} (#{archetype})" : name
  end
end
