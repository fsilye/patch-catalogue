import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: page

    property var visibleConfig
    property var textConfig
    property var scaleConfig
    property var opacityConfig
    property var colorModeConfig
    property var customColorConfig
    property var alignmentConfig
    property var horizontalOffsetConfig
    property var verticalOffsetConfig

    readonly property bool emergencyVisible: visibleConfig ? visibleConfig.value : false
    readonly property string emergencyText: textConfig ? textConfig.value : ""

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("Emergency text")
            }

            TextSwitch {
                width: parent.width
                text: qsTr("Show emergency text")
                checked: page.emergencyVisible
                onCheckedChanged: {
                    if (page.visibleConfig) {
                        page.visibleConfig.value = checked
                    }
                }
            }

            TextField {
                id: emergencyTextField

                width: parent.width
                label: qsTr("Text")
                enabled: page.emergencyVisible
                text: page.emergencyText
                onTextChanged: {
                    if (page.textConfig && page.textConfig.value !== text) {
                        page.textConfig.value = text
                    }
                }

                Connections {
                    target: page.textConfig
                    onValueChanged: {
                        if (page.textConfig && emergencyTextField.text !== page.textConfig.value) {
                            emergencyTextField.text = page.textConfig.value
                        }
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
                sliderEnabled: page.emergencyVisible
            }

            ColorSetting {
                width: parent.width
                modeConfig: page.colorModeConfig
                customColorConfig: page.customColorConfig
                settingEnabled: page.emergencyVisible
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
                sliderEnabled: page.emergencyVisible
            }

            ComboBox {
                id: alignmentCombo

                width: parent.width
                label: qsTr("Horizontal alignment")
                enabled: page.emergencyVisible
                currentIndex: page.alignmentConfig ? page.alignmentConfig.value : 1

                menu: ContextMenu {
                    MenuItem { text: qsTr("Left") }
                    MenuItem { text: qsTr("Center") }
                    MenuItem { text: qsTr("Right") }
                }

                onCurrentIndexChanged: {
                    if (page.alignmentConfig) {
                        page.alignmentConfig.value = currentIndex
                    }
                }

                Connections {
                    target: page.alignmentConfig
                    onValueChanged: {
                        if (page.alignmentConfig && alignmentCombo.currentIndex !== page.alignmentConfig.value) {
                            alignmentCombo.currentIndex = page.alignmentConfig.value
                        }
                    }
                }
            }

            ResetSlider {
                width: parent.width
                config: page.horizontalOffsetConfig
                label: qsTr("Horizontal offset")
                unit: "dp"
                minimumValue: -100
                maximumValue: 100
                stepSize: 1
                defaultValue: 0
                sliderEnabled: page.emergencyVisible
            }

            ResetSlider {
                width: parent.width
                config: page.verticalOffsetConfig
                label: qsTr("Vertical offset")
                unit: "dp"
                minimumValue: -300
                maximumValue: 300
                stepSize: 1
                defaultValue: 0
                sliderEnabled: page.emergencyVisible
            }
        }
    }
}
