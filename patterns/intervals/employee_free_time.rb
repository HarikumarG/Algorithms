# Write a function to find the common free time for all employees from a list called schedule. Each employee's schedule is a list of non-overlapping intervals, sorted by start time, representing the times that employee is busy (their meetings). The function should return the finite, non-zero length intervals during which every employee is free, sorted in order. Free time is the gaps that sit between busy periods once all the schedules are combined.
# There's no fixed workday here, so time before everyone's first meeting or after everyone's last doesn't count — that's what "finite" means.
# Input:
# schedule = [[[2,4],[7,10]],[[1,5]],[[6,9]]]
# Output:
# [[5,6]]
# Explanation: The three employees collectively have only one common free time interval, which is from 5 to 6.

class Solution
    def employeeFreeTime(schedule)
        # merge the schedules
        merged = []
        merge(schedule, merged)

        # sort the schedules
        merged.sort_by! { |int| int[0] }

        # merge overlapping schedules
        combined_intervals = merge_intervals(merged)

        return find_free_times(combined_intervals)
    end


    private

    def merge(schedule, merged)
        schedule.each do |employee|
            employee.each do |actual_schedule|
                merged << actual_schedule
            end
        end
        return true
    end

    def merge_intervals(merged)
        result = []
        merged.each do |interval|
            if result.empty? || interval[0] > result.last[1]
                result << interval
            else
                result.last[1] = [result.last[1], interval[1]].max
            end
        end
        return result
    end

    def find_free_times(intervals)
        result = []
        intervals.each_with_index do |int, idx|
            next if idx == 0
            result << [intervals[idx-1][1], int[0]]
        end
        return result
    end
end

s = Solution.new
puts s.employeeFreeTime([[[2,4],[7,10]],[[1,5]],[[6,9]]]).inspect
