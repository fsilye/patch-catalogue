import QtQuick 2.6
import Sailfish.Silica 1.0

Dialog {
    id: picker

    property color initialColor: "#ffffff"
    property real hue: 0
    property real saturation: 0
    property real value: 1
    readonly property color selectedColor: hsvToColor(hue, saturation, value)

    signal colorSelected(color selected)

    canAccept: true
    allowedOrientations: Orientation.All

    onOpened: setFromColor(initialColor)
    onDone: {
        if (result === DialogResult.Accepted) {
            colorSelected(selectedColor)
        }
    }

    function hsvToColor(h, s, v) {
        var chroma = v * s
        var hh = (h % 360) / 60
        var x = chroma * (1 - Math.abs(hh % 2 - 1))
        var r = 0
        var g = 0
        var b = 0

        if (hh < 1) {
            r = chroma
            g = x
        } else if (hh < 2) {
            r = x
            g = chroma
        } else if (hh < 3) {
            g = chroma
            b = x
        } else if (hh < 4) {
            g = x
            b = chroma
        } else if (hh < 5) {
            r = x
            b = chroma
        } else {
            r = chroma
            b = x
        }

        var m = v - chroma
        return Qt.rgba(r + m, g + m, b + m, 1)
    }

    function setFromColor(c) {
        var max = Math.max(c.r, Math.max(c.g, c.b))
        var min = Math.min(c.r, Math.min(c.g, c.b))
        var delta = max - min
        var h = 0

        if (delta !== 0) {
            if (max === c.r) {
                h = ((c.g - c.b) / delta) % 6
            } else if (max === c.g) {
                h = (c.b - c.r) / delta + 2
            } else {
                h = (c.r - c.g) / delta + 4
            }

            h *= 60
            if (h < 0) {
                h += 360
            }
        }

        hue = h
        saturation = max === 0 ? 0 : delta / max
        value = max
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingLarge

            DialogHeader {
                acceptText: qsTr("Choose")
            }

            Item {
                id: saturationValuePicker

                width: parent.width - 2 * Theme.horizontalPageMargin
                height: width
                anchors.horizontalCenter: parent.horizontalCenter

                Rectangle {
                    anchors.fill: parent
                    color: picker.hsvToColor(picker.hue, 1, 1)

                    Rectangle {
                        width: parent.height
                        height: parent.width
                        anchors.centerIn: parent
                        rotation: -90
                        transformOrigin: Item.Center
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: Qt.rgba(1, 1, 1, 1) }
                            GradientStop { position: 1.0; color: Qt.rgba(1, 1, 1, 0) }
                        }
                    }

                    Rectangle {
                        anchors.fill: parent
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: Qt.rgba(0, 0, 0, 0) }
                            GradientStop { position: 1.0; color: Qt.rgba(0, 0, 0, 1) }
                        }
                    }
                }

                Rectangle {
                    id: saturationValueCursor

                    width: Theme.paddingLarge
                    height: width
                    radius: width / 2
                    x: picker.saturation * saturationValuePicker.width - width / 2
                    y: (1 - picker.value) * saturationValuePicker.height - height / 2
                    color: "transparent"
                    border.width: 2
                    border.color: "white"
                }

                MouseArea {
                    anchors.fill: parent
                    preventStealing: true

                    function updateFromMouse(mouse) {
                        picker.saturation = Math.max(0, Math.min(1, mouse.x / width))
                        picker.value = Math.max(0, Math.min(1, 1 - mouse.y / height))
                    }

                    onPressed: updateFromMouse(mouse)
                    onPositionChanged: {
                        if (pressed) {
                            updateFromMouse(mouse)
                        }
                    }
                }
            }

            Item {
                id: huePicker

                width: saturationValuePicker.width
                height: Theme.itemSizeSmall
                anchors.horizontalCenter: parent.horizontalCenter

                Rectangle {
                    width: parent.height
                    height: parent.width
                    anchors.centerIn: parent
                    rotation: -90
                    transformOrigin: Item.Center
                    gradient: Gradient {
                        GradientStop { position: 0.000; color: "#ff0000" }
                        GradientStop { position: 0.167; color: "#ffff00" }
                        GradientStop { position: 0.333; color: "#00ff00" }
                        GradientStop { position: 0.500; color: "#00ffff" }
                        GradientStop { position: 0.667; color: "#0000ff" }
                        GradientStop { position: 0.833; color: "#ff00ff" }
                        GradientStop { position: 1.000; color: "#ff0000" }
                    }
                }

                Rectangle {
                    width: Theme.paddingMedium
                    height: huePicker.height + Theme.paddingSmall
                    radius: width / 2
                    x: picker.hue / 360 * huePicker.width - width / 2
                    y: -Theme.paddingSmall / 2
                    color: picker.hsvToColor(picker.hue, 1, 1)
                    border.width: 2
                    border.color: "white"
                }

                MouseArea {
                    anchors.fill: parent
                    preventStealing: true

                    function updateFromMouse(mouse) {
                        picker.hue = Math.max(0, Math.min(1, mouse.x / width)) * 360
                    }

                    onPressed: updateFromMouse(mouse)
                    onPositionChanged: {
                        if (pressed) {
                            updateFromMouse(mouse)
                        }
                    }
                }
            }

            Row {
                anchors.horizontalCenter: parent.horizontalCenter
                spacing: Theme.paddingLarge

                Rectangle {
                    width: Theme.itemSizeMedium
                    height: width
                    radius: Theme.paddingSmall
                    color: picker.selectedColor
                    border.width: 1
                    border.color: Theme.secondaryColor
                }

                Label {
                    anchors.verticalCenter: parent.verticalCenter
                    text: picker.selectedColor.toString()
                    color: Theme.primaryColor
                    font.pixelSize: Theme.fontSizeLarge
                }
            }
        }
    }
}
