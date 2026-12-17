import Toybox.Lang;
import Toybox.System;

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

}