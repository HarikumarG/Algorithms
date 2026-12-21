# You're given a list of intervals intervals that is already sorted by start time and has no overlaps, plus a single interval newInterval. Write a function that returns a new list containing all the intervals after newInterval has been inserted. The returned list must stay sorted by start time and have no overlaps, so any intervals that overlap once newInterval is added should be merged together. You don't need to modify intervals in place; just build and return the result.

# Two intervals are considered overlapping if they share any common time, including if one ends exactly when another begins (e.g., [1,4] and [4,7] overlap and should be merged into [1,7]).

# Input:
# intervals = [[1,3],[6,9]]
# newInterval = [2,5]
# Output:
# [[1,5],[6,9]]
# Explanation: The new interval [2,5] overlaps with [1,3], so they are merged into [1,5].

# Input:
# intervals = [[1,2],[3,5],[6,7],[8,10]]
# newInterval = [5,6]
# Output:
# [[1,2],[3,7],[8,10]]
# Explanation: The new interval [5,6] touches [3,5] and [6,7], so all three are merged into [3,7].

class Solution
    def insert_interval(intervals, new_interval)
        merged_intervals = []

        i = 0
        len = intervals.length
        start = -1
        while i < len
            if intervals[i][1] < new_interval[0]
                merged_intervals << intervals[i]
                i += 1
                next
            end

            start = intervals[i][0]
            while i < len
                ending = intervals[i][1]
                if new_interval[1] < intervals[i][0]
                    ending = new_interval[1]
                    i -= 1
                    break
                end
                break if new_interval[1] < ending
                    
                i += 1
            end
            merged_intervals << [start, ending]
            i += 1
        end

        merged_intervals << new_interval if start == -1

        return merged_intervals
    end
end

s = Solution.new
# puts s.insert_interval([[1,3],[6,9]], [2,5]).inspect
puts s.insert_interval([[1,2],[3,5],[6,7],[9,10]], [5,8]).inspect

