class Spread < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  # Associations
  has_many :readings, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true
  validates :card_count, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 10 }

  # Scopes
  scope :free, -> { where(is_premium: false) }
  scope :premium, -> { where(is_premium: true) }
  scope :by_category, ->(cat) { where(category: cat) }

  # 포지션 정보 가져오기
  def position_at(index)
    positions[index] || {}
  end

  # 스프레드 설명 (예: "3장 카드 - 과거/현재/미래")
  def summary
    position_names = positions.map { |p| p["name"] }.compact.join(" / ")
    "#{card_count}장 카드 - #{position_names}"
  end
end
