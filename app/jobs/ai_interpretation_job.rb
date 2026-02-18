# frozen_string_literal: true

class AiInterpretationJob < ApplicationJob
  queue_as :default
  retry_on StandardError, wait: :polynomially_longer, attempts: 3

  def perform(reading_id)
    reading = Reading.find(reading_id)
    return if reading.completed? || reading.failed?

    reading.update!(status: :interpreting)
    AiInterpretationService.new(reading).interpret!

    # Turbo Stream으로 결과 브로드캐스트
    Turbo::StreamsChannel.broadcast_replace_to(
      "reading_#{reading.id}",
      target: "reading_result",
      partial: "readings/result",
      locals: { reading: reading }
    )
  rescue AiInterpretationService::InterpretationError => e
    Rails.logger.error("AI Interpretation failed for Reading ##{reading_id}: #{e.message}")

    Turbo::StreamsChannel.broadcast_replace_to(
      "reading_#{reading_id}",
      target: "reading_result",
      partial: "readings/error",
      locals: { error_message: "AI 해석 중 문제가 발생했습니다. 잠시 후 다시 시도해주세요." }
    )
  end
end
