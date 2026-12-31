import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: page

    property var visibleConfig
    property var scaleConfig
    property var opacityConfig
    property var colorModeConfig
    property var customColorConfig
    property var topMarginConfig

    readonly property bool weekdayVisible: visibleConfig ? visibleConfig.value : true

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("Day of the week")
            }

            TextSwitch {
                width: parent.width
                text: qsTr("Show day of the week")
                checked: page.weekdayVisible
                onCheckedChanged: {
                    if (page.visibleConfig) {
                        page.visibleConfig.value = checked
                    }
                }
            }

            ResetSlider {
                width: parent.width
                config: page.scaleConfig
                label: qsTr("Scale")
                percent: true
                minimumValue: 50
                maximumValue: 200
                stepSize: 5
                defaultValue: 100
                sliderEnabled: page.weekdayVisible
            }

            ResetSlider {
                width: parent.width
                config: page.opacityConfig
                label: qsTr("Opacity")
                percent: true
                minimumValue: 0
                maximumValue: 100
                stepSize: 5
                defaultValue: 100
                sliderEnabled: page.weekdayVisible
            }

            ColorSetting {
                width: parent.width
                modeConfig: page.colorModeConfig
                customColorConfig: page.customColorConfig
                settingEnabled: page.weekdayVisible
            }

            ResetSlider {
                width: parent.width
                config: page.topMarginConfig
                label: qsTr("Top margin")
                unit: "dp"
                minimumValue: 0
                maximumValue: 300
                stepSize: 1
                defaultValue: 0
                sliderEnabled: page.weekdayVisible
            }
        }
    }
}
