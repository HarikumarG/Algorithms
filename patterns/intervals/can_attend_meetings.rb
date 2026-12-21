# Write a function to check if a person can attend all the meetings scheduled without any time conflicts. Given an array intervals, where each element [s1, e1] represents a meeting starting at time s1 and ending at time e1, determine if there are any overlapping meetings. If there is no overlap between any meetings, return true; otherwise, return false.
# Note that meetings ending and starting at the same time, such as (0,5) and (5,10), do not conflict.

# Input:
# intervals = [(1,5),(3,9),(6,8)]
# Output:
# false
# Explanation: The meetings (1,5) and (3,9) overlap.

class Solution
    def canAttendMeetings(intervals)
        len = intervals.length
        return true if len < 2

        intervals.sort_by! { |interval| interval[0] }

        (1...len).each do |idx|
            return false if intervals[idx-1][1] > intervals[idx][0]
        end

        return true
    end
end

s = Solution.new
s.canAttendMeetings([(10,12),(6,9),(13,15)])
