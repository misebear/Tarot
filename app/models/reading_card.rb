class ReadingCard < ApplicationRecord
  belongs_to :reading
  belongs_to :card

  # Validations
  validates :position_index, presence: true,
            numericality: { greater_than_or_equal_to: 0 }
  validates :position_index, uniqueness: { scope: :reading_id }

  # Scopes
  scope :in_order, -> { order(:position_index) }
  scope :reversed, -> { where(is_reversed: true) }
  scope :upright, -> { where(is_reversed: false) }

  # 방향 텍스트
  def direction
    is_reversed ? "역방향" : "정방향"
  end

  def direction_en
    is_reversed ? "Reversed" : "Upright"
  end

  # 카드의 현재 방향에 맞는 키워드 반환
  def active_keywords
    if is_reversed
      card.reversed_keywords
    else
      card.upright_keywords
    end
  end

  # 카드의 현재 방향에 맞는 설명 반환
  def active_description
    if is_reversed
      card.description_reversed
    else
      card.description_upright
    end
  end

  # 디스플레이 텍스트 (예: "The Fool (정방향) - 과거")
  def display_text
    parts = ["#{card.name} (#{direction})"]
    parts << "- #{position_name}" if position_name.present?
    parts.join(" ")
  end
end
