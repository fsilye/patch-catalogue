import QtQuick 2.6
import Sailfish.Silica 1.0

Item {
    id: root

    property var config
    property string label
    property string unit
    property bool percent: false
    property real minimumValue
    property real maximumValue
    property real stepSize: 1
    property real defaultValue
    property bool sliderEnabled: true
    property real buttonRightPadding: Theme.paddingMedium

    width: parent ? parent.width : 0
    height: slider.height

    Slider {
        id: slider

        width: parent.width - resetButton.width - Theme.paddingSmall - root.buttonRightPadding
        label: root.label
        minimumValue: root.minimumValue
        maximumValue: root.maximumValue
        stepSize: root.stepSize
        enabled: root.sliderEnabled
        value: root.config ? root.config.value : root.defaultValue
        valueText: root.percent
                   ? qsTr("%1 %").arg(Math.round(value))
                   : qsTr("%1 %2").arg(Math.round(value)).arg(root.unit)
        onValueChanged: {
            if (root.config) {
                root.config.value = value
            }
        }
    }

    IconButton {
        id: resetButton

        width: Theme.itemSizeExtraSmall
        height: Theme.itemSizeExtraSmall
        icon.width: Theme.iconSizeExtraSmall
        icon.height: Theme.iconSizeExtraSmall
        x: parent.width - width - root.buttonRightPadding
        y: (parent.height - height) / 2
        icon.source: "image://theme/icon-m-reset"
        enabled: root.sliderEnabled && Math.abs(slider.value - root.defaultValue) > 0.0001
        opacity: enabled ? 1.0 : Theme.opacityLow
        onClicked: {
            if (root.config) {
                root.config.value = root.defaultValue
            }
            slider.value = root.defaultValue
        }
    }

    Connections {
        target: root.config
        onValueChanged: {
            if (root.config && Math.abs(slider.value - root.config.value) > 0.0001) {
                slider.value = root.config.value
            }
        }
    }
}
