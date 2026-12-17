import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;
using AppSettings;

class srm_wf_1App extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
        AppSettings.load();
    }

    // onStart() is called on application start up
    function onStart(state as Dictionary?) as Void {
    }

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }

    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        return [ new srm_wf_1View() ];
    }

    // New app settings have been received so trigger a UI update
    function onSettingsChanged() as Void {
        AppSettings.load();
        WatchUi.requestUpdate();
    }

}

function getApp() as srm_wf_1App {
    return Application.getApp() as srm_wf_1App;
}