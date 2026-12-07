# Given an integer array nums, write a function to rearrange the array by moving all zeros to the end while keeping the order of non-zero elements unchanged.
# Perform this operation in-place without creating a copy of the array. [2,0,4,0,9]

class MoveZero

  def initialize(nums)
    @nums = nums
    @len = nums.length
  end

  def move
    
    space_idx = find_space(0)
    non_zero_idx = space_idx

    while space_idx < @len
      non_zero_idx = find_occupied(non_zero_idx+1)
      
      break if non_zero_idx == @len

      swap(space_idx, non_zero_idx)

      space_idx += 1
    end
  end

  def display
    puts @nums.inspect
  end

  private

  def find_space(idx)
    idx += 1 while idx < @len && @nums[idx] != 0
    idx
  end

  def find_occupied(idx)
    idx += 1 while idx < @len && @nums[idx] == 0
    idx
  end

  def swap(a, b)
    temp = @nums[a]
    @nums[a] = @nums[b]
    @nums[b] = temp
  end

end

zero = MoveZero.new([0,2])
zero.move
zero.display

