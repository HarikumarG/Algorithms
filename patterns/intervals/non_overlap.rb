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
