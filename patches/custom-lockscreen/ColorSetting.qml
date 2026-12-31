import QtQuick 2.6
import Sailfish.Silica 1.0

Item {
    id: root

    property var modeConfig
    property var customColorConfig
    property string label: qsTr("Color")
    property bool settingEnabled: true

    readonly property int colorMode: modeConfig ? modeConfig.value : 0
    readonly property color customColor: customColorConfig ? customColorConfig.value : "#ffffff"

    width: parent ? parent.width : 0
    height: column.height
    enabled: settingEnabled

    Column {
        id: column
        width: parent.width
        spacing: Theme.paddingMedium

        ComboBox {
            id: modeCombo

            width: parent.width
            label: root.label
            currentIndex: root.colorMode

            menu: ContextMenu {
                MenuItem { text: qsTr("Default") }
                MenuItem { text: qsTr("Ambience color") }
                MenuItem {
                    text: qsTr("Custom")
                    onClicked: colorDialog.open()
                }
            }

            onCurrentIndexChanged: {
                if (root.modeConfig) {
                    root.modeConfig.value = currentIndex
                }
            }

            Connections {
                target: root.modeConfig
                onValueChanged: {
                    if (root.modeConfig && modeCombo.currentIndex !== root.modeConfig.value) {
                        modeCombo.currentIndex = root.modeConfig.value
                    }
                }
            }
        }

        BackgroundItem {
            id: customColorItem

            width: parent.width
            height: Theme.itemSizeSmall
            visible: root.colorMode === 2
            onClicked: colorDialog.open()

            Label {
                anchors {
                    left: parent.left
                    leftMargin: Theme.horizontalPageMargin
                    right: colorValue.left
                    rightMargin: Theme.paddingMedium
                    verticalCenter: parent.verticalCenter
                }
                text: qsTr("Custom color")
                color: customColorItem.highlighted ? Theme.highlightColor : Theme.primaryColor
                truncationMode: TruncationMode.Fade
            }

            Label {
                id: colorValue

                anchors {
                    right: swatch.left
                    rightMargin: Theme.paddingMedium
                    verticalCenter: parent.verticalCenter
                }
                text: root.customColor.toString()
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeExtraSmall
            }

            Rectangle {
                id: swatch

                width: Theme.iconSizeMedium
                height: width
                radius: width / 2
                anchors {
                    right: parent.right
                    rightMargin: Theme.horizontalPageMargin
                    verticalCenter: parent.verticalCenter
                }
                color: root.customColor
                border.width: 1
                border.color: Theme.secondaryColor
            }
        }
    }

    LockColorPicker {
        id: colorDialog

        initialColor: root.customColor

        onColorSelected: {
            if (root.customColorConfig) {
                root.customColorConfig.value = selected.toString()
            }
        }
    }
}
