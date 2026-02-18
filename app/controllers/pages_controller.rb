# frozen_string_literal: true

class PagesController < ApplicationController
  def home
    @spreads = Spread.all
    @recent_readings = current_user.readings.recent.limit(5).includes(:spread, reading_cards: :card)
    @stats = {
      total_readings: current_user.readings.count,
      total_cards: Card.count,
      total_spreads: Spread.count
    }
  end
end
