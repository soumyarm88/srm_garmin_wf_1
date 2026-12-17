using Toybox.Graphics;

class DrawingHelper {
    static function drawText(dc, x, y, font, text, justify, defaultColor, overrideColor) {
        var fg = (overrideColor != null) ? overrideColor : defaultColor;
        //dc.setColor(fg, Graphics.COLOR_DK_GRAY);
        dc.setColor(fg, Graphics.COLOR_TRANSPARENT);
        dc.drawText(x, y, font, text, justify);
    }
}