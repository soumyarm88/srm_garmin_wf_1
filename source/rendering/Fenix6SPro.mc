import Toybox.Lang;
import Toybox.System;
import Toybox.Graphics;

class Fenix6SPro {
    static function renderClock(dc, ct) {
        if (ct == null) {
            return;
        }

        var time = DateTimeUtils.formatTime(ct);

        DrawingHelper.drawText(dc, 120, 120, AppSettings.mFontClock, time,
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null
        );

        var secs = DateTimeUtils.formatSeconds(ct);

        DrawingHelper.drawText(dc, 202, 100, AppSettings.mFontUbuntuMono16, secs,
            Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null
        );

        var timezone = DateTimeUtils.formatTimeZone(ct);
        
        DrawingHelper.drawText(dc, 202, 134, AppSettings.mFontUbuntuMono14, timezone,
            Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null
        );
    }

    static function renderDate(dc, today) {
        var dateFields = DateTimeUtils.getDateFields(today);

        DrawingHelper.drawText(dc, 120, 86, AppSettings.mFontUbuntuMono14, dateFields[:label],
            Graphics.TEXT_JUSTIFY_CENTER | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null);

        DrawingHelper.drawText(dc, 6, 86, AppSettings.mFontUbuntuMono14, dateFields[:weekOfYear]+"/"+dateFields[:weeksInYear],
            Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, Graphics.COLOR_LT_GRAY);

        DrawingHelper.drawText(dc, 234, 86, AppSettings.mFontUbuntuMono14, dateFields[:dayOfYear]+"/"+dateFields[:daysInYear],
            Graphics.TEXT_JUSTIFY_RIGHT | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, Graphics.COLOR_LT_GRAY);
    }

    static function renderIndiaTime(dc) {
        dc.drawBitmap(10, 146, AppSettings.flagIndia);
        var timeInIndia = DateTimeUtils.formatIndiaTimeString();
        DrawingHelper.drawText(dc, 30, 150, AppSettings.mFontUbuntuMono14, timeInIndia,
            Graphics.TEXT_JUSTIFY_LEFT | Graphics.TEXT_JUSTIFY_VCENTER, 
            Graphics.COLOR_WHITE, null);
    }

    static function renderLines(dc) {
        DrawingHelper.drawHorizontalLine(dc, 80, null, null);
        DrawingHelper.drawHorizontalLine(dc, 160, null, null);
    }
}