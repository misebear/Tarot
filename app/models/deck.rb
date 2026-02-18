class Deck < ApplicationRecord
  extend FriendlyId
  friendly_id :name, use: :slugged

  # Associations
  has_many :cards, dependent: :destroy

  # Validations
  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true

  # Scopes
  scope :default, -> { find_by(is_default: true) }

  # 기본 덱 반환 (없으면 첫 번째 덱)
  def self.current
    find_by(is_default: true) || first
  end
end
