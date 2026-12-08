# Write a function to sort a given integer array nums in-place (and without the built-in sort function), 
# where the array contains n integers that are either 0, 1, and 2 and represent the colors red, white, and blue.
# Arrange the objects so that same-colored ones are adjacent, in the order of red, white, and blue (0, 1, 2).

class Color

  COLORS = { red: 0, white: 1, blue: 2}.freeze

  def sort(nums)
    @nums = nums
    @len = nums.length

    next_start_idx = color_sort(0, COLORS[:red])
    next_start_idx = color_sort(next_start_idx, COLORS[:white])
    # not needed for blue since once red and white are sorted, blue would be already sorted.
  end

  private 

  def find_not_color_index(start_idx, type)
    idx = start_idx
    idx += 1 while idx < @len && @nums[idx] == type
    idx
  end

  def find_color_index(start_idx, type)
    idx = start_idx
    idx += 1 while idx < @len && @nums[idx] != type
    idx
  end

  def color_sort(start_idx, type)
    non_color = find_not_color_index(start_idx, type)
    color_idx = non_color

    while non_color < @len
      color_idx = find_color_index(color_idx+1, type)

      break if color_idx == @len

      @nums[non_color], @nums[color_idx] = @nums[color_idx], @nums[non_color]
      non_color += 1
    end

    return non_color
  end

end

c = Color.new
nums = [2,1,2,0,1,0,1,0,1]
c.sort(nums)
puts nums.inspect
