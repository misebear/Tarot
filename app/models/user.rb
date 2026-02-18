class User < ApplicationRecord
  # Devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         :omniauthable, omniauth_providers: [:google_oauth2]

  # Associations
  has_many :readings, dependent: :destroy
  has_many :journals, dependent: :destroy

  # Validations
  validates :email, presence: true, uniqueness: true

  # Scopes
  scope :active, -> { where(active: true) }

  # OmniAuth callback
  def self.from_omniauth(auth)
    where(provider: auth.provider, uid: auth.uid).first_or_create do |user|
      user.email = auth.info.email
      user.password = Devise.friendly_token[0, 20]
      user.name = auth.info.name
      user.avatar_url = auth.info.image
    end
  end

  # 최근 리딩 통계
  def reading_stats
    {
      total: readings.count,
      this_month: readings.where("created_at >= ?", Time.current.beginning_of_month).count,
      last_reading: readings.order(created_at: :desc).first&.created_at
    }
  end
end
