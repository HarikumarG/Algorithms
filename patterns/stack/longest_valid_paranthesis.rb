# Given a string containing just the characters '(' and ')', find the length of the longest valid (well-formed) parentheses substring. A well-formed parentheses string is one that follows these rules:

# Open brackets must be closed by a matching pair in the correct order.
# For example, given the string "(()", the longest valid parentheses substring is "()", which has a length of 2. Another example is the string ")()())", where the longest valid parentheses substring is "()()", which has a length of 4.

# Example 1:
# Inputs:
# s = "())))"
# Output:
# 2
# (Explanation: The longest valid parentheses substring is "()")

# Example 2:
# Inputs:
# s = "((()()())"
# Output:
# 8
# (Explanation: The longest valid parentheses substring is "(()()())" with a length of 8)

# Example 3:
# Inputs:
# s = ""
# Output:
# 0
 
class Solution
  def longest_valid_parentheses(s)
    stack = []
    result = 0
    curr = 0
    start = nil

    s.each_char.with_index do |ch, index|
        if ch == '('
            stack << [ch, index]
        else
            result = [result, curr].max
            prev_char, idx = stack.pop
            if prev_char == '('
                start = idx if start.nil?
                curr += 2
            else
                curr = 0
                start = nil
            end
        end
    end

    result = [result, curr].max if stack.empty? || (!start.nil? && stack.last[1] < start)

    return result
  end
end

s = Solution.new
puts s.longest_valid_parentheses("((()()())")
