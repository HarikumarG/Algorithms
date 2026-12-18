# Write a function to find the length of the longest substring containing the same letter in a given string s (consisting of only uppercase English letters), after performing at most k operations in which you can choose any character of the string and change it to any other uppercase English letter. Each operation changes one character at one position, so changing three Bs to As uses 3 operations.
# Input:
# s = "BBABCCDD"
# k = 2
# Output:
# 5
# Explanation: Replace the 'A' and the first 'C' with 'B' to form "BBBBBCDD". That uses 2 operations, one for each character changed. The longest substring with identical letters is "BBBBB", which has a length of 5.


class Solution
    def characterReplacement(s, k)
        freq = Hash.new(0)
        start = 0
        max_freq = 0
        result = 0

        (0...s.length).each do |ending|
            freq[s[ending]] += 1
            max_freq = [max_freq, freq[s[ending]]].max

            curr_window = ending - start + 1
            if k + max_freq >= curr_window
                result = [result, curr_window].max
            else
                freq[s[start]] -= 1
                start += 1
            end
        end

        return result
    end
end

s = Solution.new
s.characterReplacement("BCBABCCCCA", 2)
