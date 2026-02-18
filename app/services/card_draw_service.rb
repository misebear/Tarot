# frozen_string_literal: true

class CardDrawService
  REVERSED_PROBABILITY = 0.35 # 35% 확률로 역방향

  def initialize(reading, spread)
    @reading = reading
    @spread = spread
  end

  def execute!
    deck = Deck.current
    raise "No deck available" unless deck

    available_cards = deck.cards.to_a.shuffle
    drawn_cards = available_cards.first(@spread.card_count)

    drawn_cards.each_with_index do |card, index|
      position = @spread.position_at(index)

      @reading.reading_cards.create!(
        card: card,
        position_index: index,
        is_reversed: rand < REVERSED_PROBABILITY,
        position_name: position["name"],
        position_meaning: position["meaning"]
      )
    end

    @reading.reading_cards.reload
  end
end
