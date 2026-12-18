import Toybox.Lang;
import Toybox.System;
import Toybox.Time;
import Toybox.Time.Gregorian;

class DateTimeUtils {

    static function formatTime(clockTime as System.ClockTime) as String {
        var timeFormat = "$1$:$2$";
        var hours = clockTime.hour;

        if (!AppSettings.mUseMilitaryFormat) {
            if (hours > 12) {
                hours = hours - 12;
            } else if (hours == 0) {
                hours = 12;
            }
        } else if (AppSettings.mUseMilitaryFormat) {
            timeFormat = "$1$$2$";
            hours = hours.format("%02d");
        }

        return Lang.format(timeFormat, [hours.format("%02d"), clockTime.min.format("%02d")]);
    }

    static function formatSeconds(clockTime as System.ClockTime) as String {
        return clockTime.sec.format("%02d");
    }

    static function formatTimeZone(clockTime as System.ClockTime) as String {
        var offsetSec = clockTime.timeZoneOffset;
        var dstFlag = clockTime.dst;
        
        if (offsetSec == null || offsetSec == 0) {
            return "UTC";
        }

        var isDst = (dstFlag != null && dstFlag != 0);
        if (offsetSec == -28800) {
            return isDst ? "AKDT" : "PST";
        } else if (offsetSec == -25200) {
            return isDst ? "PDT" : "MST";
        }

        var tzMap = {
            -36000 => "HST",
            -32400 => "AKST",
            -21600 => "MDT",
            -18000 => "EST",
            -14400 => "EDT",
            19800  => "IST"
        };

        var label = tzMap.get(offsetSec);
        return (label != null) ? label : ("UTC" + (offsetSec / 3600));
    }

    static function formatIndiaTimeString() as String {
        // IST is permanently UTC + 5 hours 30 minutes (19,800 seconds)
        var istMoment = Time.now().add(new Time.Duration(19800)); 

        // Extract time components using utcInfo() so local timezone isn't applied
        var istInfo = Gregorian.utcInfo(istMoment, Time.FORMAT_SHORT);

        // 12-hour clock format is ignored to avoid the need of showing AM/PM.
        return Lang.format("$1$:$2$", [istInfo.hour.format("%02d"), istInfo.min.format("%02d")]);
    }

    static function getDateFields(today as Time.Moment) as Dictionary {
        var todayInfo = Gregorian.info(today, Time.FORMAT_MEDIUM);
        var startOfYear = Gregorian.moment({:year => todayInfo.year, :month => 1, :day => 1});
        var startOfNextYear = Gregorian.moment({:year => todayInfo.year + 1, :month => 1, :day => 1});

        // 1. "THU, DEC 17"
        var dateString = Lang.format("$1$, $2$ $3$", [
            todayInfo.day_of_week.toUpper(),
            todayInfo.month.toUpper(),
            todayInfo.day
        ]);

        // 2. Day of year (1-based)
        var dayOfYear = (today.subtract(startOfYear).value() / Gregorian.SECONDS_PER_DAY) + 1;

        // 3. Number of days in the year
        var daysInYear = startOfNextYear.subtract(startOfYear).value() / Gregorian.SECONDS_PER_DAY;

        // 4. Week of year (1-based)
        var weekOfYear = getIsoWeekNumber(today, dayOfYear, startOfYear, daysInYear);

        // 5. Number of weeks in the year
        var weeksInYear = getIsoWeeksInYear(today, daysInYear);

        return {
            :label => dateString,           // "THU, DEC 17"
            :dayOfYear => dayOfYear,        // 351
            :daysInYear => daysInYear,      // 365
            :weekOfYear => weekOfYear,      // 50
            :weeksInYear => weeksInYear     // 52 or 53
        };
    }

    private static function getIsoWeeksInYear(startOfYear as Time.Moment, daysInYear as Number) as Number {
        // A year has 53 ISO weeks if Dec 31 is a Thursday (or Wednesday in a leap year)
        var firstDayOfYear = Gregorian.utcInfo(startOfYear, Time.FORMAT_SHORT).day_of_week;
        if (firstDayOfYear == 5 || (firstDayOfYear == 4 && daysInYear==366)) {
            return 53;
        }
        return 52;
    }

    private static function getIsoWeekNumber(
            today as Time.Moment, 
            dayOfYear as Number, 
            startOfYear as Time.Moment,
            daysInYear as Number) as Number {
        // Convert Garmin day_of_week (1=Sun..7=Sat) to ISO weekday (1=Mon..7=Sun)
        var todayInfo = Gregorian.info(today, Time.FORMAT_SHORT);
        var isoDayOfWeek = (todayInfo.day_of_week == 1) ? 7 : (todayInfo.day_of_week - 1);
        
        // Calculate raw ISO week
        var week = (dayOfYear - isoDayOfWeek + 10) / 7;
        if (week < 1) {
            // Date belongs to the last week of the previous year (52 or 53)
            return getIsoWeeksInYear(startOfYear, daysInYear);
        } else if (week > getIsoWeeksInYear(startOfYear, daysInYear)) {
            // Date belongs to Week 1 of the next year
            return 1;
        }
        return week;
    }

}