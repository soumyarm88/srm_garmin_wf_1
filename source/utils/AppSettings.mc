import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Application.Properties;
import Toybox.Lang;

module AppSettings {
    // Declared without initializers (default to null until load() runs)
    var mDefaultFg;
    var mBgColor;
    var mBaseFont;
    var mTimeFont;
    var mUseMilitaryFormat;
    var mUse24HourClock;

    function load() {
        mDefaultFg = fromOrDefault(
            Properties.getValue("ForegroundColor"),
            Lang.Number,
            Graphics.COLOR_WHITE
        );
        mBgColor = fromOrDefault(
            Properties.getValue("BackgroundColor"),
            Lang.Number,
            Graphics.COLOR_BLACK
        );
        mBaseFont = fromOrDefault(
            WatchUi.loadResource(Rez.Fonts.Ubuntu14),
            WatchUi.FontResource,
            Graphics.FONT_TINY
        );
        mTimeFont = fromOrDefault(
            null,
            WatchUi.FontResource,
            Graphics.FONT_SYSTEM_NUMBER_HOT
        );
        mUseMilitaryFormat = fromOrDefault(
            Properties.getValue("UseMilitaryFormat"),
            Lang.Boolean,
            false
        );
        mUse24HourClock = fromOrDefault(
            Properties.getValue("Use24HourClock"),
            Lang.Boolean,
            false
        );
    }

    // Type-safe declarative fallback: returns val only if non-null and of expectedType
    function fromOrDefault(val, expectedType, fallback) {
        if (val != null && val instanceof expectedType) {
            return val;
        }
        return fallback;
    }
}