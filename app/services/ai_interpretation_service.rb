# frozen_string_literal: true

class AiInterpretationService
  GUARDRAIL_TOPICS = %w[건강 질병 생명 사망 투자 주식 암호화폐 소송 자살 자해].freeze

  class InterpretationError < StandardError; end

  def initialize(reading)
    @reading = reading
    @user = reading.user
  end

  def interpret!
    prompt = PromptBuilderService.new(@reading).build
    response = call_ai(prompt)
    parsed = parse_response(response)

    @reading.update!(
      ai_summary: parsed[:summary],
      ai_detailed: parsed[:detailed],
      ai_action_items: parsed[:action_items],
      ai_comfort_message: parsed[:comfort],
      status: :completed
    )

    @reading
  rescue StandardError => e
    @reading.update!(status: :failed, metadata: { error: e.message })
    raise InterpretationError, "AI 해석 실패: #{e.message}"
  end

  private

  def call_ai(prompt)
    client = OpenAI::Client.new(access_token: ENV["OPENAI_API_KEY"])
    client.chat(parameters: {
      model: ENV.fetch("OPENAI_MODEL", "gpt-4o"),
      messages: prompt,
      temperature: 0.7,
      max_tokens: 2000,
      response_format: { type: "json_object" }
    })
  end

  def parse_response(response)
    content = response.dig("choices", 0, "message", "content")
    raise InterpretationError, "AI 응답이 비어있습니다" if content.blank?

    parsed = JSON.parse(content, symbolize_names: true)

    {
      summary: parsed[:summary] || "해석을 완료했습니다.",
      detailed: parsed[:detailed] || content,
      action_items: Array(parsed[:action_items]).first(3),
      comfort: parsed[:comfort] || "당신의 여정을 응원합니다. ✨"
    }
  rescue JSON::ParserError
    # JSON 파싱 실패 시 전체 텍스트를 detailed에 저장
    {
      summary: content.truncate(100),
      detailed: content,
      action_items: [],
      comfort: ""
    }
  end
end
