# Given an array of integers representing card values, write a function to calculate the maximum score you can achieve by picking exactly k cards.

# You must pick cards in order from either end. You can take some cards from the beginning, then switch to taking cards from the end, but you cannot skip cards or pick from the middle.

# For example, with k = 3:

# Take the first 3 cards: valid
# Take the last 3 cards: valid
# Take the first card, then the last 2 cards: valid
# Take the first 2 cards, then the last card: valid
# Take card at index 0, skip some, then take card at index 5: not valid (skipping cards)
# Constraints: 1 <= k <= cards.length

class Card

    def max_points(cards, k)
        len = cards.length

        sum = cards[0...k].sum
        result = sum

        (1..k).each do |i|
            sum += cards[len-i] - cards[k-i]
            result = [result, sum].max
        end

        return result
    end

end

c = Card.new
puts c.max_points([4,9,3,5,3,11,2], 3)


