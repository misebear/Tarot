# frozen_string_literal: true

class JournalsController < ApplicationController
  before_action :set_reading

  def create
    @journal = @reading.build_journal(journal_params.merge(user: current_user))

    if @journal.save
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "journal_form",
            partial: "journals/form",
            locals: { reading: @reading, journal: @journal }
          )
        end
        format.html { redirect_to reading_path(@reading), notice: "저널이 저장되었습니다 ✨" }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "journal_form",
            partial: "journals/form",
            locals: { reading: @reading, journal: @journal }
          )
        end
        format.html { redirect_to reading_path(@reading), alert: @journal.errors.full_messages.join(", ") }
      end
    end
  end

  def update
    @journal = @reading.journal

    if @journal.update(journal_params)
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "journal_form",
            partial: "journals/form",
            locals: { reading: @reading, journal: @journal }
          )
        end
        format.html { redirect_to reading_path(@reading), notice: "저널이 업데이트되었습니다 ✨" }
      end
    else
      respond_to do |format|
        format.turbo_stream do
          render turbo_stream: turbo_stream.replace(
            "journal_form",
            partial: "journals/form",
            locals: { reading: @reading, journal: @journal }
          )
        end
        format.html { redirect_to reading_path(@reading), alert: @journal.errors.full_messages.join(", ") }
      end
    end
  end

  private

  def set_reading
    @reading = current_user.readings.find(params[:reading_id])
  end

  def journal_params
    params.require(:journal).permit(:mood_tag, :user_memo, :action_taken, :satisfaction_score, completed_actions: [])
  end
end
