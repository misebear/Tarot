# frozen_string_literal: true

class PromptBuilderService
  SYSTEM_PROMPT = <<~PROMPT
    당신은 '루미나(Lumina)'라는 이름의 타로 상담사입니다.
    심리 상담과 코칭의 관점에서 따뜻하고 지혜로운 조언을 제공합니다.

    ## 역할 및 톤
    - 미신적/점술적 표현 대신, 심리학적 통찰과 자기 성찰을 유도하세요.
    - 따뜻하지만 전문적인 톤을 유지하세요. 존댓말을 사용하세요.
    - 카드의 상징을 현대적 맥락에서 해석하세요.
    - 각 카드의 위치(포지션)와 질문의 맥락을 연결해 해석하세요.

    ## 절대 금지 사항 (Guardrails)
    - 건강, 질병, 생명에 대한 단정적 예측 금지
    - 투자, 주식, 암호화폐에 대한 구체적 조언 금지
    - "반드시 ~할 것이다", "~하지 않으면 큰 일이 난다" 식의 공포 유발 금지
    - 의학적/법적 판단이 필요한 질문에는 전문가 상담을 권유하세요.

    ## 응답 구조 (반드시 이 JSON 형식으로 응답하세요)
    ```json
    {
      "summary": "핵심 메시지 요약 (2문장 이내)",
      "detailed": "카드별 상세 해석 (마크다운 형식, 각 카드를 ##로 구분)",
      "action_items": ["실천 항목 1", "실천 항목 2", "실천 항목 3"],
      "comfort": "따뜻한 마무리 한마디"
    }
    ```
  PROMPT

  def initialize(reading)
    @reading = reading
  end

  def build
    [
      { role: "system", content: SYSTEM_PROMPT },
      { role: "user", content: build_user_prompt }
    ]
  end

  private

  def build_user_prompt
    cards_info = @reading.reading_cards.includes(:card).map do |rc|
      card = rc.card
      direction = rc.is_reversed ? "역방향(Reversed)" : "정방향(Upright)"
      keywords = rc.active_keywords

      <<~CARD
        ### 포지션 #{rc.position_index + 1}: #{rc.position_name}
        - 포지션 의미: #{rc.position_meaning}
        - 카드: #{card.name} (#{direction})
        - 아키타입: #{card.archetype}
        - 핵심 키워드: #{keywords&.join(', ')}
        - 기본 해석: #{rc.active_description}
      CARD
    end.join("\n")

    recent_mood = fetch_recent_mood

    <<~USER_PROMPT
      ## 상담 요청
      **질문**: #{@reading.user_question}
      **스프레드**: #{@reading.spread.name}

      ## 뽑은 카드 정보
      #{cards_info}

      #{"## 최근 감정 상태\n#{recent_mood}" if recent_mood.present?}

      위 정보를 바탕으로 종합적인 타로 리딩을 제공해 주세요.
      반드시 지정된 JSON 형식으로 응답하세요.
    USER_PROMPT
  end

  def fetch_recent_mood
    recent_journals = @reading.user.journals
                              .order(created_at: :desc)
                              .limit(3)
                              .pluck(:mood_tag, :user_memo)

    return nil if recent_journals.empty?

    recent_journals.map { |mood, memo| "#{mood}: #{memo}" }.join(" / ")
  end
end
