using Toybox.Graphics;

class DrawingHelper {
    var defaultFg = Graphics.COLOR_WHITE;

    static function drawText(dc, x, y, font, text, justify, defaultColor, overrideColor) {
        var fg = (overrideColor != null) ? overrideColor : defaultColor;
        //dc.setColor(fg, Graphics.COLOR_DK_GRAY);
        dc.setColor(fg, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, y, font, text, justify);
    }

    static function drawLine(dc, x1, y1, x2, y2, overrideColor, overridePenWidth) {
        dc.setColor(overrideColor != null ? overrideColor : AppSettings.mFgColor, Graphics.COLOR_TRANSPARENT);
        dc.setPenWidth(overridePenWidth !=null ? overridePenWidth : 1);
        dc.drawLine(x1, y1, x2, y2);
    }

    static function drawHorizontalLine(dc, y, overrideColor, overridePenWidth) {
        drawLine(dc, 0, y, 240, y, overrideColor, overridePenWidth);
    }
}