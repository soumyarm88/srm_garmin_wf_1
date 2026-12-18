import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Application.Properties;
import Toybox.Lang;

module AppSettings {
    // Declared without initializers (default to null until load() runs)
    var mFgColor;
    var mBgColor;
    var mFontUbuntuMono14;
    var mFontUbuntuMono16;
    var mFontUbuntuMono18;
    var mFontClock;;
    var mUseMilitaryFormat;
    var mUse24HourClock;
    var flagIndia;

    function load() {
        mFgColor = fromOrDefault(
            Properties.getValue("ForegroundColor"),
            Lang.Number,
            Graphics.COLOR_WHITE
        );
        mBgColor = fromOrDefault(
            Properties.getValue("BackgroundColor"),
            Lang.Number,
            Graphics.COLOR_BLACK
        );
        mFontUbuntuMono14 = fromOrDefault(
            WatchUi.loadResource(Rez.Fonts.UbuntuMono14),
            WatchUi.FontResource,
            Graphics.FONT_XTINY
        );
        mFontUbuntuMono16 = fromOrDefault(
            WatchUi.loadResource(Rez.Fonts.UbuntuMono16),
            WatchUi.FontResource,
            Graphics.FONT_TINY
        );
        mFontUbuntuMono18 = fromOrDefault(
            WatchUi.loadResource(Rez.Fonts.UbuntuMono18),
            WatchUi.FontResource,
            Graphics.FONT_TINY
        );
        mFontClock = fromOrDefault(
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
        flagIndia = WatchUi.loadResource(Rez.Drawables.IndiaFlag);
    }

    // Type-safe declarative fallback: returns val only if non-null and of expectedType
    function fromOrDefault(val, expectedType, fallback) {
        if (val != null && val instanceof expectedType) {
            return val;
        }
        return fallback;
    }
}