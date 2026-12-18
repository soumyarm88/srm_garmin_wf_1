import Toybox.Graphics;
import Toybox.System;
import Toybox.WatchUi;
using AppSettings;

class srm_wf_1View extends WatchUi.WatchFace {

    function initialize() {
        WatchFace.initialize();
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        // Intentionally empty: all rendering uses dc directly in onUpdate(dc)
    }

    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
    }

    // Update the view
    function onUpdate(dc as Dc) as Void {
        var ct = System.getClockTime();
        //var now = Time.now();
        var today = Time.today();

        dc.setColor(AppSettings.mFgColor, AppSettings.mBgColor);
        dc.clear();

        Fenix6SPro.renderClock(dc, ct);
        Fenix6SPro.renderDate(dc, today);
        Fenix6SPro.renderIndiaTime(dc);
        Fenix6SPro.renderLines(dc);
    }

    // Called when this View is removed from the screen. Save the
    // state of this View here. This includes freeing resources from
    // memory.
    function onHide() as Void {
    }

    // The user has just looked at their watch. Timers and animations may be started here.
    function onExitSleep() as Void {
    }

    // Terminate any active timers and prepare for slow updates.
    function onEnterSleep() as Void {
    }

}
