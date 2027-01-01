// Launcher Search List: an app icon by its .desktop Icon= value.
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.0
import Sailfish.Silica 1.0

Item {
    id: root
    property string icon
    property real size: Theme.iconSizeMedium
    width: size
    height: size

    Loader {
        id: lipstickIcon
        anchors.fill: parent
        source: "LipstickIcon.qml"
        onLoaded: {
            item.iconSize = Qt.binding(function () { return root.size })
            item.icon = Qt.binding(function () { return root.icon })
        }
    }

    // If Sailfish.Lipstick is not there
    Image {
        anchors.fill: parent
        visible: lipstickIcon.status === Loader.Error
        sourceSize { width: width; height: height }
        source: !visible || root.icon === "" ? ""
                : root.icon.charAt(0) === "/" ? "file://" + root.icon
                : "image://theme/" + root.icon
    }
}
