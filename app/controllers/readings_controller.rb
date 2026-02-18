# frozen_string_literal: true

class ReadingsController < ApplicationController
  def index
    @readings = current_user.readings
                            .recent
                            .includes(:spread, reading_cards: :card)
                            .page(params[:page])
                            .per(10)
  end

  def new
    @spreads = Spread.all.order(:card_count)
  end

  def create
    spread = Spread.find(params[:spread_id])

    @reading = current_user.readings.create!(
      spread: spread,
      user_question: params[:user_question],
      status: :pending
    )

    # Draw cards
    CardDrawService.new(@reading, spread).execute!

    # Request AI interpretation (async)
    @reading.update!(status: :interpreting)
    AiInterpretationJob.perform_later(@reading.id)

    redirect_to reading_path(@reading)
  rescue ActiveRecord::RecordInvalid => e
    flash[:error] = e.record.errors.full_messages.join(", ")
    redirect_to new_reading_path
  end

  def show
    @reading = current_user.readings
                           .includes(reading_cards: :card, spread: {})
                           .find(params[:id])
    @journal = @reading.journal || @reading.build_journal(user: current_user)
  end
end
