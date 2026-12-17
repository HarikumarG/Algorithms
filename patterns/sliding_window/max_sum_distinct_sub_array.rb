# Given an integer array nums and an integer k, write a function to identify the highest possible sum of a subarray within nums, where the subarray meets the following criteria: its length is k, and all of its elements are unique. If no such subarray exists, return 0.
# Example 1: Input:
# nums = [3, 2, 2, 3, 4, 6, 7, 7, -1]
# k = 4
# Output:
# 20

class Solution
    def max_sum(nums, k)
        sum = 0
        result = -Float::INFINITY
        freq = Hash.new(0)
        
        (0...nums.length).each do |i|
            freq[nums[i]] += 1
            sum += nums[i]
            next if i < k-1

            result = [result, sum].max if freq.size == k
            start = i-(k-1)
            sum -= nums[start]
            freq[nums[start]] -= 1
            freq.delete(nums[start]) if freq[nums[start]] == 0
        end

        return result == -Float::INFINITY ? 0 : result
    end
end

s = Solution.new
puts s.max_sum([3, 2, 2, 3, 4, 6, 7, 7, -1], 4)
