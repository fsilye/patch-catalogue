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

    readonly property bool dateVisible: visibleConfig ? visibleConfig.value : true

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("Date")
            }

            TextSwitch {
                width: parent.width
                text: qsTr("Show date")
                checked: page.dateVisible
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
                sliderEnabled: page.dateVisible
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
                sliderEnabled: page.dateVisible
            }

            ColorSetting {
                width: parent.width
                modeConfig: page.colorModeConfig
                customColorConfig: page.customColorConfig
                settingEnabled: page.dateVisible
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
                sliderEnabled: page.dateVisible
            }
        }
    }
}
