import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: page

    property var scaleConfig
    property var opacityConfig
    property var colorModeConfig
    property var customColorConfig
    property var alignmentConfig
    property var verticalOffsetConfig
    property var horizontalOffsetConfig

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: qsTr("Everything")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                text: qsTr("These settings affect the clock, weekday, date and weather together.")
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeExtraSmall
                wrapMode: Text.Wrap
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
            }

            ColorSetting {
                width: parent.width
                modeConfig: page.colorModeConfig
                customColorConfig: page.customColorConfig
            }

            ComboBox {
                id: alignmentCombo

                width: parent.width
                label: qsTr("Horizontal alignment")
                description: qsTr("Alignment of each lock-screen item.")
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
                config: page.verticalOffsetConfig
                label: qsTr("Vertical offset")
                unit: "dp"
                minimumValue: -500
                maximumValue: 500
                stepSize: 1
                defaultValue: 0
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
            }
        }
    }
}
