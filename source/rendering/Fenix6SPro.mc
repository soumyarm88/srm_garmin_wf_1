import Toybox.Lang;
import Toybox.System;
import Toybox.Graphics;

class Fenix6SPro {
    static function renderClock(dc, ct) {
        if (ct == null) {
            return;
        }

        var time = DateTimeUtils.formatTime(ct);

        DrawingHelper.drawText(dc, 120, 120, AppSettings.mTimeFont, time,
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null
        );
    }

    static function renderTimezone(dc, ct) {
        if (ct == null) {
            return;
        }

        var timezone = DateTimeUtils.formatTimeZone(ct);
        
        DrawingHelper.drawText(dc, 200, 134, AppSettings.mBaseFont, timezone,
            Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null
        );
    }
}