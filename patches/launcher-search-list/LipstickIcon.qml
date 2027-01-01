// Launcher Search List: the home screen's own icon item, loaded by AppIcon
// so the page still works if Sailfish.Lipstick cannot be loaded.
import QtQuick 2.0
import Sailfish.Lipstick 1.0

LauncherIcon {
    property real iconSize
    size: iconSize
}
