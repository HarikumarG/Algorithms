# Given an integer array nums, write a function to rearrange the array by moving all zeros to the end while keeping the order of non-zero elements unchanged.
# Perform this operation in-place without creating a copy of the array. [2,0,4,0,9]

class MoveZero

  def initialize(nums)
    @nums = nums
    @len = nums.length
  end

  def move
    available = first_space
    
    return true unless available > 0

    find_zero_idx = available-1

    while find_zero_idx > 0

      if @nums[find_zero_idx] == 0
        tmp = @nums[find_zero_idx]
        @nums[find_zero_idx] = @nums[available]
        @nums[available] = tmp
      end

      find_zero_idx -= 1
    end
  end

  def display
    puts @nums.inspect
  end

  private

  def first_space
    idx = @len-1
    while idx >= 0 && @nums[idx] == 0
      idx -= 1
    end
    idx
  end

end

zero = MoveZero.new([2,0,4,0,9])
zero.move
zero.display

1. Ban the GIDs for invite email
2. Make content static for every
3. Ban reminder emails for spam GIDS
