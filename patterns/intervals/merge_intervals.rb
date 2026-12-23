# Write a function to consolidate overlapping intervals within a given array intervals, where each interval intervals[i] consists of a start time starti and an end time endi.
# Two intervals are considered overlapping if they share any common time, including if one ends exactly when another begins (e.g., [1,4] and [4,5] overlap and should be merged into [1,5]).
# The function should return an array of the merged intervals so that no two intervals overlap and all the intervals collectively cover all the time ranges in the original input.

# Input:
# intervals = [[3,5],[1,4],[7,9],[6,8]]
# Output:
# [[1,5],[6,9]]
# Explanation: The intervals [3,5] and [1,4] overlap and are merged into [1,5]. Similarly, [7,9] and [6,8] overlap and are merged into [6,9].

class Solution
    def mergeIntervals(intervals)
        len = intervals.length
        
        return intervals if len < 2

        intervals.sort_by! { |int| int[0] }
        merged = []
        
        i = 0
        while i < len-1 && intervals[i][1] < intervals[i+1][0]
            merged << intervals[i]
            i += 1
        end

        new_interval = intervals[i]
        i += 1
        while i < len && intervals[i][0] <= new_interval[1]
            new_interval[0] = [intervals[i][0], new_interval[0]].min
            new_interval[1] = [intervals[i][1], new_interval[1]].max
            i += 1
        end

        merged << new_interval

        while i < len
            merged << intervals[i]
            i += 1
        end

        return merged
    end
end

# Optimised version

# def merge_intervals(intervals)
#     sorted_intervals = intervals.sort_by { |interval| interval[0] }
#     merged = []
        
#     sorted_intervals.each do |interval|
#         if merged.empty? || interval[0] > merged.last[1]
#             merged << interval
#         else
#             merged.last[1] = [interval[1], merged.last[1]].max
#         end
#     end
#     merged
# end

s = Solution.new
puts s.mergeIntervals([[1,3],[2,6],[8,10],[15,18]]).inspect
