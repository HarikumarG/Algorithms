# Write a function to return the length of the longest substring of s in which every character is distinct. A substring is a contiguous block of characters, so "bcd" is a substring of "abcde" but "ace" is not.
# Example 1: Input:
# s = "eghghhgg"
# Output:
# 3
# The longest substring without repeating characters is "egh" with length of 3.

class Solution
    def longestSubstringWithoutRepeat(s)
        result = 0
        start = 0
        visited = Set.new

        (0...s.length).each do |i|
            unless visited.include?(s[i])
                visited.add(s[i])
            else
                while visited.include?(s[i])
                    visited.delete(s[start])
                    start += 1
                end
                visited.add(s[i])
            end
            
            result = [result, i-start+1].max
        end
        return result
    end
end

s = Solution.new
puts s.longestSubstringWithoutRepeat("substring")
