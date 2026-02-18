# frozen_string_literal: true

class ApplicationController < ActionController::Base
  helper_method :current_user

  private

  # MVP: Guest user (Devise 비활성화)
  def current_user
    @current_user ||= User.find_or_create_by!(email: "guest@tarot.local") do |u|
      u.password = SecureRandom.hex(20)
      u.name = "Guest"
    end
  end
end
