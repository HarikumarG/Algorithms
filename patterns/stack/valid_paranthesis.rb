# Given an input string s consisting solely of the characters '(', ')', '{', '}', '[' and ']', determine whether s is a valid string.
# A string is considered valid if every opening bracket is closed by a matching type of bracket and in the correct order, and every closing bracket has a corresponding opening bracket of the same type.
# Example 1:
# Inputs:
# s = "(){({})}"
# Output:
# True

# Example 2:
# Inputs:
# s = "(){({}})"
# Output:
# False

class Solution
    def isValid(s)
        stack = []
        mapping = { "}" => "{", ")" => "(", "]" => "[" }

        (0...s.length).each do |i|
            if mapping.key?(s[i])
                if stack.empty? || stack.last != mapping[s[i]]
                    return false
                end
                stack.pop
            else
                stack << s[i]
            end
        end

        return stack.empty?
    end
end

puts Solution.new.isValid("()(())")
