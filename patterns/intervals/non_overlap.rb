# Write a function to return the minimum number of intervals that must be removed from a given array intervals, where intervals[i] consists of a starting point starti and an ending point endi, to ensure that the remaining intervals do not overlap. Intervals that only touch at their endpoints are not considered overlapping (e.g., [2,5] and [5,7] do not overlap).
# Input:
# intervals = [[1,3],[5,8],[4,10],[11,13]]
# Output:
# 1
# Explanation: Removing the interval [4,10] leaves all other intervals non-overlapping.

class Solution
    def nonOverlappingIntervals(intervals)
        len = intervals.length
        return 0 if len < 2

        intervals.sort_by! { |interval| interval[1] }

        last_valid_interval = intervals[0]
        valid = 1

        intervals.drop(1).each do |int|
            if int[0] >= last_valid_interval[1]
                valid += 1
                last_valid_interval = int
            end
        end

        return len - valid
    end
end

s = Solution.new
puts s.nonOverlappingIntervals([[1,3],[5,8],[4,10],[11,13]])
