# Write a function to calculate the total amount of water trapped between bars on an elevation map, where each bar's width is 1.
# The input is given as an array of n non-negative integers height representing the height of each bar.

class Water
  def total(height)
    @len = height.length
    result = 0

    left, left_max = 0, height[0]
    right, right_max = @len-1, height[@len-1]

    while left < right
      if right_max > left_max
        left += 1
        if height[left] < left_max
          result += left_max - height[left]
        else
          left_max = height[left]
        end
      else
        right -= 1
        if height[right] < right_max
          result += right_max - height[right]
        else
          right_max = height[right]
        end
      end
    end

    return result.positive? ? result : 0
  end
end

water = Water.new
puts water.total([3, 4, 1, 2, 2, 5, 1, 0, 2])
