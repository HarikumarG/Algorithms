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
        result = -Float::INFINITY
        len = cards.length

        i = k-1
        left = k-1
        right = len-1
        sum = 0
        size = 0

        while left >= 0
            while i >= 0
                sum += cards[i]
                i -= 1
            end
            result = [result, sum].max

            sum -= cards[left]
            left -= 1

            sum += cards[right]
            right -= 1
        end
        result = [result, sum].max

        return result
    end

end

c = Card.new
puts c.max_points([4,9,3,5,3,11,2], 3)


