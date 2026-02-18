# frozen_string_literal: true

puts "🃏 Seeding Tarot Database..."

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# 1. Default Deck
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
deck = Deck.find_or_create_by!(slug: "rider-waite") do |d|
  d.name = "Rider-Waite-Smith"
  d.description = "가장 대중적인 클래식 타로 덱. 아서 에드워드 웨이트가 디자인하고 파멜라 콜먼 스미스가 그린 78장의 카드."
  d.art_style = "classic"
  d.is_default = true
end

puts "  ✅ Deck: #{deck.name}"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# 2. Major Arcana (22장)
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
MAJOR_ARCANA = [
  {
    number: 0, name: "The Fool", slug: "the-fool", archetype: "The Fool",
    description_upright: "새로운 시작, 자유로운 영혼, 모험과 가능성의 문이 열립니다. 두려움 없이 첫 발을 내딛을 때입니다.",
    description_reversed: "무모한 행동, 준비 없는 도전, 현실 도피. 무계획적인 결정은 낭패를 부를 수 있습니다.",
    meanings: {
      upright: { keywords: ["새로운 시작", "모험", "자유", "순수", "신뢰"], love: "새로운 만남의 가능성", career: "새 프로젝트 시작", finance: "예상치 못한 기회" },
      reversed: { keywords: ["무모함", "위험", "경솔", "우유부단", "방황"], love: "성급한 관계", career: "준비 부족", finance: "충동적 지출" }
    }
  },
  {
    number: 1, name: "The Magician", slug: "the-magician", archetype: "The Magician",
    description_upright: "당신에게는 원하는 것을 현실로 만들 능력이 있습니다. 의지와 집중력으로 목표를 달성하세요.",
    description_reversed: "재능의 낭비, 속임수, 자신감 부족. 능력을 잘못된 방향으로 사용하고 있을 수 있습니다.",
    meanings: {
      upright: { keywords: ["창조력", "의지력", "집중", "능력", "행동"], love: "매력적인 존재감", career: "리더십 발휘", finance: "투자 적기" },
      reversed: { keywords: ["기만", "조작", "미숙", "낭비", "혼란"], love: "진정성 부족", career: "실력 과시", finance: "사기 주의" }
    }
  },
  {
    number: 2, name: "The High Priestess", slug: "the-high-priestess", archetype: "The High Priestess",
    description_upright: "직관과 내면의 목소리에 귀 기울이세요. 보이지 않는 진실이 당신을 인도합니다.",
    description_reversed: "직관 무시, 비밀 유지 실패, 표면적 판단. 내면의 지혜와 단절된 상태입니다.",
    meanings: {
      upright: { keywords: ["직관", "신비", "내면의 지혜", "잠재의식", "인내"], love: "깊은 감정적 연결", career: "직관적 판단", finance: "숨겨진 기회" },
      reversed: { keywords: ["비밀", "표면적", "혼란", "불안", "무시"], love: "감정 억압", career: "정보 부족", finance: "숨겨진 리스크" }
    }
  },
  {
    number: 3, name: "The Empress", slug: "the-empress", archetype: "The Empress",
    description_upright: "풍요와 창조의 에너지가 넘칩니다. 사랑, 아름다움, 풍성함이 당신을 감싸고 있습니다.",
    description_reversed: "창조적 막힘, 의존성, 과잉 보호. 자신을 가꾸는 것을 소홀히 하고 있습니다.",
    meanings: {
      upright: { keywords: ["풍요", "모성", "창조", "아름다움", "자연"], love: "깊은 사랑", career: "창의적 성과", finance: "재정적 풍요" },
      reversed: { keywords: ["의존", "과보호", "정체", "불임", "방치"], love: "질투/집착", career: "번아웃", finance: "낭비" }
    }
  },
  {
    number: 4, name: "The Emperor", slug: "the-emperor", archetype: "The Emperor",
    description_upright: "질서와 안정의 힘. 규율과 리더십으로 상황을 통제하고 구조를 만들어 가세요.",
    description_reversed: "권위주의, 유연성 부족, 통제욕. 지나친 경직성이 관계와 성장을 막고 있습니다.",
    meanings: {
      upright: { keywords: ["권위", "구조", "리더십", "안정", "보호"], love: "안정적 관계", career: "승진/인정", finance: "체계적 관리" },
      reversed: { keywords: ["독재", "경직", "무질서", "미성숙", "반항"], love: "지배적 관계", career: "권력 남용", finance: "무계획" }
    }
  },
  {
    number: 5, name: "The Hierophant", slug: "the-hierophant", archetype: "The Hierophant",
    description_upright: "전통과 가르침의 가치를 존중하세요. 멘토나 영적 안내자가 나타날 수 있습니다.",
    description_reversed: "관습에 대한 도전, 독자적 길, 형식주의. 자신만의 믿음 체계를 세울 때입니다.",
    meanings: {
      upright: { keywords: ["전통", "교육", "멘토", "영적 성장", "도덕"], love: "전통적 관계", career: "멘토링", finance: "안전한 투자" },
      reversed: { keywords: ["반항", "독창성", "비전통", "자유", "이단"], love: "비전통적 관계", career: "독립", finance: "새로운 방식" }
    }
  },
  {
    number: 6, name: "The Lovers", slug: "the-lovers", archetype: "The Lovers",
    description_upright: "사랑과 조화, 중요한 선택의 순간. 마음의 소리를 따라 진정한 연결을 찾으세요.",
    description_reversed: "불화, 가치관 충돌, 잘못된 선택. 관계의 균형이 무너지거나 유혹에 빠질 수 있습니다.",
    meanings: {
      upright: { keywords: ["사랑", "조화", "선택", "파트너십", "가치관"], love: "운명적 만남", career: "이상적 파트너십", finance: "균형 잡힌 투자" },
      reversed: { keywords: ["불화", "갈등", "유혹", "불균형", "후회"], love: "이별/갈등", career: "의견 충돌", finance: "잘못된 선택" }
    }
  },
  {
    number: 7, name: "The Chariot", slug: "the-chariot", archetype: "The Chariot",
    description_upright: "강한 의지와 결단력으로 승리를 향해 나아가세요. 어려움을 극복하고 목표를 달성합니다.",
    description_reversed: "방향 상실, 자기 통제 실패, 공격적 태도. 목표를 재설정하고 냉정해질 필요가 있습니다.",
    meanings: {
      upright: { keywords: ["승리", "의지", "결단", "전진", "자기제어"], love: "적극적 추진", career: "목표 달성", finance: "성공적 투자" },
      reversed: { keywords: ["실패", "좌절", "통제 상실", "공격", "방향 상실"], love: "강압적", career: "프로젝트 실패", finance: "손실" }
    }
  },
  {
    number: 8, name: "Strength", slug: "strength", archetype: "Strength",
    description_upright: "내적 힘과 용기로 두려움을 극복하세요. 부드러움 속에 진정한 강함이 있습니다.",
    description_reversed: "자기 의심, 나약함, 감정 억압. 내면의 힘을 잃어버리고 두려움에 지배당하고 있습니다.",
    meanings: {
      upright: { keywords: ["내면의 힘", "용기", "인내", "자비", "자신감"], love: "성숙한 사랑", career: "끈기 있는 노력", finance: "장기 투자" },
      reversed: { keywords: ["나약함", "의심", "포기", "불안", "억압"], love: "불안정", career: "무기력", finance: "인내력 부족" }
    }
  },
  {
    number: 9, name: "The Hermit", slug: "the-hermit", archetype: "The Hermit",
    description_upright: "내면의 빛을 따라 고독 속에서 진리를 찾으세요. 성찰과 명상의 시간이 필요합니다.",
    description_reversed: "과도한 고립, 외로움, 현실 도피. 세상과 단절되어 자신만의 세계에 갇혀 있습니다.",
    meanings: {
      upright: { keywords: ["성찰", "고독", "지혜", "내면 탐구", "멘토"], love: "혼자만의 시간", career: "연구/학습", finance: "신중한 분석" },
      reversed: { keywords: ["고립", "외로움", "완고", "현실 도피", "은둔"], love: "관계 회피", career: "소통 부족", finance: "판단력 흐림" }
    }
  },
  {
    number: 10, name: "Wheel of Fortune", slug: "wheel-of-fortune", archetype: "Wheel of Fortune",
    description_upright: "운명의 수레바퀴가 돌아갑니다. 변화의 싸이클 속에서 행운과 기회를 잡으세요.",
    description_reversed: "나쁜 운, 저항, 통제 불가. 변화에 저항하기보다 흐름에 맡기는 것이 현명합니다.",
    meanings: {
      upright: { keywords: ["운명", "행운", "변화", "싸이클", "전환점"], love: "운명적 전환", career: "기회의 문", finance: "횡재" },
      reversed: { keywords: ["불운", "저항", "정체", "반복", "악순환"], love: "타이밍 안 맞음", career: "리스크", finance: "손실 주의" }
    }
  },
  {
    number: 11, name: "Justice", slug: "justice", archetype: "Justice",
    description_upright: "공정함과 진실, 인과응보. 올바른 판단과 균형 잡힌 결정이 요구됩니다.",
    description_reversed: "불공정, 편견, 책임 회피. 객관적 시각을 잃고 불균형한 판단을 내리고 있습니다.",
    meanings: {
      upright: { keywords: ["정의", "공정", "진실", "균형", "책임"], love: "공평한 관계", career: "법적 성공", finance: "공정한 거래" },
      reversed: { keywords: ["불공정", "편견", "거짓", "불균형", "회피"], love: "불평등한 관계", career: "법적 분쟁", finance: "부당한 결과" }
    }
  },
  {
    number: 12, name: "The Hanged Man", slug: "the-hanged-man", archetype: "The Hanged Man",
    description_upright: "자발적 희생과 새로운 관점. 멈춤 속에서 깨달음을 얻고 상황을 다르게 보게 됩니다.",
    description_reversed: "불필요한 희생, 지연, 고집. 멈춰야 할 때를 알면서도 놓지 못하고 있습니다.",
    meanings: {
      upright: { keywords: ["희생", "관점 전환", "기다림", "깨달음", "포기"], love: "기다림의 미학", career: "관점 변화", finance: "투자 보류" },
      reversed: { keywords: ["지연", "고집", "무의미한 희생", "정체", "이기심"], love: "관계 정체", career: "시간 낭비", finance: "손절 필요" }
    }
  },
  {
    number: 13, name: "Death", slug: "death", archetype: "Death",
    description_upright: "끝과 시작, 근본적 변환. 낡은 것을 내려놓아야 새로운 것이 올 수 있습니다.",
    description_reversed: "변화에 대한 저항, 정체, 집착. 이미 끝난 것을 놓지 못해 성장이 막혀 있습니다.",
    meanings: {
      upright: { keywords: ["변환", "끝", "새 시작", "정리", "재탄생"], love: "관계 변화", career: "커리어 전환", finance: "재정 구조 변경" },
      reversed: { keywords: ["저항", "정체", "집착", "두려움", "미련"], love: "이별 거부", career: "변화 회피", finance: "손실 고집" }
    }
  },
  {
    number: 14, name: "Temperance", slug: "temperance", archetype: "Temperance",
    description_upright: "균형과 조화, 절제의 미덕. 극단을 피하고 중용의 길을 걸어가세요.",
    description_reversed: "불균형, 과잉, 조급함. 극단적인 생활 방식이 건강과 관계를 해치고 있습니다.",
    meanings: {
      upright: { keywords: ["균형", "절제", "조화", "인내", "통합"], love: "안정적 관계", career: "팀워크", finance: "균형 잡힌 재정" },
      reversed: { keywords: ["과잉", "불균형", "갈등", "조급", "극단"], love: "극단적 감정", career: "과로", finance: "과소비" }
    }
  },
  {
    number: 15, name: "The Devil", slug: "the-devil", archetype: "The Devil",
    description_upright: "유혹과 속박, 물질적 집착. 당신을 묶고 있는 것이 무엇인지 직시하세요.",
    description_reversed: "해방, 속박으로부터의 탈출, 자기 인식. 중독이나 나쁜 습관을 끊을 힘이 생깁니다.",
    meanings: {
      upright: { keywords: ["유혹", "속박", "중독", "집착", "물질"], love: "독성 관계", career: "탐욕", finance: "빚/도박" },
      reversed: { keywords: ["해방", "각성", "자유", "탈출", "극복"], love: "관계 정화", career: "독립", finance: "빚 청산" }
    }
  },
  {
    number: 16, name: "The Tower", slug: "the-tower", archetype: "The Tower",
    description_upright: "급격한 변화와 파괴, 깨달음의 순간. 기존 구조가 무너지지만 재건의 기회가 옵니다.",
    description_reversed: "변화에 대한 저항, 불안감, 지연된 충격. 피할 수 없는 변화를 두려워하고 있습니다.",
    meanings: {
      upright: { keywords: ["파괴", "충격", "깨달음", "해방", "변화"], love: "갑작스러운 이별", career: "해고/변동", finance: "재정적 충격" },
      reversed: { keywords: ["회피", "불안", "저항", "두려움", "지연"], love: "위기 회피", career: "불안정", finance: "서서히 악화" }
    }
  },
  {
    number: 17, name: "The Star", slug: "the-star", archetype: "The Star",
    description_upright: "희망과 영감, 치유의 빛. 어둠 뒤에 찾아온 평화롭고 밝은 미래를 믿으세요.",
    description_reversed: "희망 상실, 낙담, 자기 불신. 꿈을 잃고 방향성 없이 표류하고 있습니다.",
    meanings: {
      upright: { keywords: ["희망", "영감", "치유", "평화", "신뢰"], love: "순수한 사랑", career: "영감 가득", finance: "밝은 전망" },
      reversed: { keywords: ["절망", "불신", "방향 상실", "낙담", "갈증"], love: "사랑에 실망", career: "의욕 상실", finance: "불확실" }
    }
  },
  {
    number: 18, name: "The Moon", slug: "the-moon", archetype: "The Moon",
    description_upright: "환상과 불안, 무의식의 세계. 두려움을 직면하고 직관을 통해 진실을 찾으세요.",
    description_reversed: "혼란 해소, 두려움 극복, 진실 밝혀짐. 안개가 걷히고 상황이 명확해집니다.",
    meanings: {
      upright: { keywords: ["환상", "직관", "불안", "무의식", "비밀"], love: "불확실한 감정", career: "불안정", finance: "숨겨진 리스크" },
      reversed: { keywords: ["명확", "진실", "극복", "해소", "각성"], love: "진심 확인", career: "명확한 방향", finance: "리스크 해소" }
    }
  },
  {
    number: 19, name: "The Sun", slug: "the-sun", archetype: "The Sun",
    description_upright: "기쁨과 성공, 활력과 축복. 모든 것이 밝고 긍정적인 에너지로 가득합니다.",
    description_reversed: "지연된 성공, 과도한 낙관, 번아웃. 좋은 일이 올 것이지만 조금 더 시간이 필요합니다.",
    meanings: {
      upright: { keywords: ["기쁨", "성공", "활력", "축복", "낙관"], love: "행복한 관계", career: "성공", finance: "풍요" },
      reversed: { keywords: ["지연", "번아웃", "과대평가", "표면적", "흐림"], love: "표면적 행복", career: "과로", finance: "기대 이하" }
    }
  },
  {
    number: 20, name: "Judgement", slug: "judgement", archetype: "Judgement",
    description_upright: "심판과 부활, 내면의 소명. 과거를 정리하고 더 높은 목적을 향해 일어나세요.",
    description_reversed: "자기 비판, 후회, 변화 거부. 과거에 매여 앞으로 나아가지 못하고 있습니다.",
    meanings: {
      upright: { keywords: ["심판", "부활", "소명", "각성", "해방"], love: "관계 재평가", career: "새로운 소명", finance: "결산" },
      reversed: { keywords: ["자기비판", "후회", "미련", "거부", "지연"], love: "과거 집착", career: "기회 놓침", finance: "결정 미룸" }
    }
  },
  {
    number: 21, name: "The World", slug: "the-world", archetype: "The World",
    description_upright: "완성과 성취, 세계와의 조화. 하나의 여정이 완성되고 새로운 싸이클이 시작됩니다.",
    description_reversed: "미완성, 지연, 부족함. 마무리 짓지 못한 것들이 앞으로 나아가는 것을 막고 있습니다.",
    meanings: {
      upright: { keywords: ["완성", "성취", "통합", "여행", "성공"], love: "완벽한 사랑", career: "목표 달성", finance: "결실" },
      reversed: { keywords: ["미완성", "지연", "좌절", "부족", "정체"], love: "관계 미완성", career: "마무리 부족", finance: "불만족" }
    }
  }
].freeze

MAJOR_ARCANA.each do |data|
  deck.cards.find_or_create_by!(slug: data[:slug]) do |card|
    card.name = data[:name]
    card.suit = "major"
    card.number = data[:number]
    card.archetype = data[:archetype]
    card.description_upright = data[:description_upright]
    card.description_reversed = data[:description_reversed]
    card.meanings = data[:meanings]
    card.keywords = data.dig(:meanings, :upright, :keywords) || []
  end
end

puts "  ✅ Major Arcana: #{deck.cards.where(suit: 'major').count}장"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# 3. Minor Arcana (56장)
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
SUITS = {
  wands: { name_ko: "완드", element: "불", theme: "열정, 창조, 행동" },
  cups: { name_ko: "컵", element: "물", theme: "감정, 사랑, 직관" },
  swords: { name_ko: "검", element: "바람", theme: "지성, 갈등, 진실" },
  pentacles: { name_ko: "펜타클", element: "땅", theme: "물질, 재정, 안정" }
}.freeze

MINOR_CARDS = {
  1 => { name: "Ace", archetype: "에이스", upright: "시작, 가능성, 영감", reversed: "혼란, 기회 놓침, 지연" },
  2 => { name: "Two", archetype: "이중성", upright: "균형, 선택, 파트너십", reversed: "불균형, 우유부단, 갈등" },
  3 => { name: "Three", archetype: "성장", upright: "확장, 협력, 창조", reversed: "지연, 비협조, 과잉" },
  4 => { name: "Four", archetype: "안정", upright: "안정, 기반, 보호", reversed: "정체, 억압, 불안정" },
  5 => { name: "Five", archetype: "갈등", upright: "도전, 갈등, 변화", reversed: "화해, 회복, 수용" },
  6 => { name: "Six", archetype: "조화", upright: "조화, 나눔, 향수", reversed: "불균형, 이기심, 고착" },
  7 => { name: "Seven", archetype: "탐구", upright: "탐구, 인내, 전환", reversed: "좌절, 포기, 방향 상실" },
  8 => { name: "Eight", archetype: "움직임", upright: "진전, 변화, 노력", reversed: "정체, 속박, 조급" },
  9 => { name: "Nine", archetype: "완숙", upright: "완성 직전, 지혜, 성취", reversed: "불안, 지연, 불만족" },
  10 => { name: "Ten", archetype: "완결", upright: "완성, 결실, 새 시작의 준비", reversed: "과부하, 붕괴, 피로" },
  11 => { name: "Page", archetype: "학습자", upright: "배움, 호기심, 메시지", reversed: "미성숙, 게으름, 거짓 소식" },
  12 => { name: "Knight", archetype: "행동가", upright: "행동, 추진, 모험", reversed: "성급, 무모, 지연" },
  13 => { name: "Queen", archetype: "양육자", upright: "성숙, 돌봄, 직관", reversed: "감정적, 의존적, 불안정" },
  14 => { name: "King", archetype: "통치자", upright: "리더십, 안정, 관대함", reversed: "독재, 경직, 무능" }
}.freeze

SUIT_SPECIFIC = {
  wands: {
    upright_prefix: "열정과 창조의 ",
    reversed_prefix: "에너지 소진과 ",
    upright_keywords: ["열정", "의지", "창조"],
    reversed_keywords: ["소진", "좌절", "무기력"]
  },
  cups: {
    upright_prefix: "감정과 사랑의 ",
    reversed_prefix: "감정적 혼란과 ",
    upright_keywords: ["사랑", "감정", "직관"],
    reversed_keywords: ["감정 과잉", "실연", "냉담"]
  },
  swords: {
    upright_prefix: "지적 명확함과 ",
    reversed_prefix: "혼란과 ",
    upright_keywords: ["진실", "명확", "결단"],
    reversed_keywords: ["혼란", "갈등", "거짓"]
  },
  pentacles: {
    upright_prefix: "물질적 안정과 ",
    reversed_prefix: "재정적 불안과 ",
    upright_keywords: ["안정", "풍요", "현실"],
    reversed_keywords: ["불안정", "낭비", "탐욕"]
  }
}.freeze

SUITS.each do |suit, suit_info|
  MINOR_CARDS.each do |num, card_data|
    slug = "#{card_data[:name].downcase}-of-#{suit}"
    full_name = "#{card_data[:name]} of #{suit.to_s.capitalize}"
    specific = SUIT_SPECIFIC[suit]

    upright_desc = "#{specific[:upright_prefix]}#{card_data[:upright]}. #{suit_info[:name_ko]}의 에너지가 #{card_data[:archetype]}의 형태로 나타납니다."
    reversed_desc = "#{specific[:reversed_prefix]}#{card_data[:reversed]}. #{suit_info[:name_ko]}의 에너지가 역전되어 도전적 상황을 만듭니다."

    upright_kw = specific[:upright_keywords] + card_data[:upright].split(", ")
    reversed_kw = specific[:reversed_keywords] + card_data[:reversed].split(", ")

    deck.cards.find_or_create_by!(slug: slug) do |card|
      card.name = full_name
      card.suit = suit.to_s
      card.number = num
      card.archetype = card_data[:archetype]
      card.description_upright = upright_desc
      card.description_reversed = reversed_desc
      card.meanings = {
        upright: { keywords: upright_kw, love: "#{suit_info[:name_ko]}의 #{card_data[:upright]}", career: "#{suit_info[:theme]} 관련 기회", finance: "#{specific[:upright_prefix]}기회" },
        reversed: { keywords: reversed_kw, love: "#{suit_info[:name_ko]}의 #{card_data[:reversed]}", career: "#{suit_info[:theme]} 관련 도전", finance: "#{specific[:reversed_prefix]}주의" }
      }
      card.keywords = upright_kw
    end
  end
end

puts "  ✅ Minor Arcana: #{deck.cards.where.not(suit: 'major').count}장"
puts "  📊 Total Cards: #{deck.cards.count}장"

# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
# 4. Spreads (스프레드)
# ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
spreads_data = [
  {
    name: "원카드 스프레드",
    slug: "one-card",
    description: "가장 심플한 스프레드. 하나의 카드로 오늘의 메시지를 받아보세요.",
    card_count: 1,
    category: "general",
    positions: [
      { index: 0, name: "메시지", meaning: "지금 당신에게 가장 필요한 메시지" }
    ]
  },
  {
    name: "쓰리카드 스프레드",
    slug: "three-card",
    description: "과거-현재-미래의 흐름을 읽는 기본 스프레드.",
    card_count: 3,
    category: "general",
    positions: [
      { index: 0, name: "과거", meaning: "현재 상황에 영향을 준 과거의 에너지" },
      { index: 1, name: "현재", meaning: "지금 이 순간 가장 중요한 에너지" },
      { index: 2, name: "미래", meaning: "현재 흐름이 이어질 때 나타날 가능성" }
    ]
  },
  {
    name: "연애 스프레드",
    slug: "love-spread",
    description: "두 사람의 관계를 깊이 들여다보는 5장 스프레드.",
    card_count: 5,
    category: "love",
    is_premium: true,
    positions: [
      { index: 0, name: "나의 마음", meaning: "관계에서 나의 현재 감정과 욕구" },
      { index: 1, name: "상대의 마음", meaning: "상대방의 감정과 의도" },
      { index: 2, name: "관계의 과거", meaning: "두 사람의 관계에 영향을 미친 과거" },
      { index: 3, name: "관계의 도전", meaning: "극복해야 할 과제" },
      { index: 4, name: "관계의 미래", meaning: "관계가 발전할 수 있는 방향" }
    ]
  },
  {
    name: "켈틱 크로스",
    slug: "celtic-cross",
    description: "가장 포괄적인 10장 스프레드. 상황의 모든 측면을 깊이 분석합니다.",
    card_count: 10,
    category: "general",
    is_premium: true,
    positions: [
      { index: 0, name: "현재 상황", meaning: "질문자의 현재 에너지와 상황" },
      { index: 1, name: "도전/장애물", meaning: "현재 직면한 핵심 도전" },
      { index: 2, name: "무의식적 영향", meaning: "인식하지 못하는 내면의 영향력" },
      { index: 3, name: "과거의 영향", meaning: "현재에 영향을 미치는 과거 사건" },
      { index: 4, name: "의식적 목표", meaning: "의식적으로 바라는 최선의 결과" },
      { index: 5, name: "가까운 미래", meaning: "가까운 시일 내 펼쳐질 상황" },
      { index: 6, name: "자아 인식", meaning: "현재 상황에서의 자기 인식" },
      { index: 7, name: "외부 환경", meaning: "주변 환경이 미치는 영향" },
      { index: 8, name: "희망과 두려움", meaning: "가장 큰 기대와 걱정" },
      { index: 9, name: "최종 결과", meaning: "현재 에너지가 이어질 때의 최종 방향" }
    ]
  }
]

spreads_data.each do |data|
  Spread.find_or_create_by!(slug: data[:slug]) do |s|
    s.name = data[:name]
    s.description = data[:description]
    s.card_count = data[:card_count]
    s.category = data[:category]
    s.positions = data[:positions]
    s.is_premium = data[:is_premium] || false
  end
end

puts "  ✅ Spreads: #{Spread.count}개"
puts "\n🎉 Seeding complete!"
