# Given an array of integers nums and an integer k, find the maximum sum of any contiguous subarray of size k.

class SubArray

  def max_sum(nums, k)
    len = nums.length
    result = -Float::INFINITY
    curr_sum = 0

    left = 0
    right = 0

    while right < len
      if right < k
        curr_sum += nums[right]
        right += 1
        next
      end

      result = [result, curr_sum].max

      curr_sum -= nums[left]
      left += 1

      curr_sum += nums[right]
      right += 1
    end
    result = [result, curr_sum].max

    return result
  end
end

s = SubArray.new
puts s.max_sum([2, 1, 5, 1, 3, 2], 3)
