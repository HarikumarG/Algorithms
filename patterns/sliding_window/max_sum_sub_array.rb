# Given an array of integers nums and an integer k, find the maximum sum of any contiguous subarray of size k.

class SubArray

  def max_sum(nums, k)
    @nums = nums
    @len = nums.length
    @window = k

    result = window_sum(0)
    curr_sum = result
    left = 0
    right = k-1

    puts result

    while right < @len-1
      right += 1
      curr_sum += @nums[right]
      curr_sum -= @nums[left]
      left += 1
      puts curr_sum
      result = [curr_sum, result].max
    end

    return result
  end

  private

  def window_sum(start)
    sum = 0
    idx = 0
    while idx < @window
      sum += @nums[idx+start]
      idx += 1
    end
    return sum
  end

end

s = SubArray.new
puts s.max_sum([2, 1, 5, 1, 3, 2], 3)
