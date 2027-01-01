// Launcher Combined 1.9: a label with a row of choices, one of them picked.
import QtQuick 2.0
import Sailfish.Silica 1.0

Item {
    id: row

    property alias label: title.text
    property var options: []       // values to choose from
    property var names: []         // text for each value; default the value itself
    property var current           // the picked value; none if not in options
    signal picked(var value)

    width: parent.width
    height: Math.max(Theme.itemSizeMedium, choices.height + 2 * Theme.paddingSmall)

    Label {
        id: title
        x: Theme.horizontalPageMargin
        anchors.verticalCenter: parent.verticalCenter
        width: parent.width - choices.width - 2 * Theme.horizontalPageMargin - Theme.paddingMedium
        truncationMode: TruncationMode.Fade
    }

    Row {
        id: choices
        anchors {
            right: parent.right
            rightMargin: Theme.horizontalPageMargin
            verticalCenter: parent.verticalCenter
        }
        spacing: Theme.paddingSmall

        Repeater {
            model: row.options.length

            BackgroundItem {
                id: choice
                readonly property bool on: row.current === row.options[index]
                width: Math.max(Theme.itemSizeSmall, choiceText.implicitWidth + 2 * Theme.paddingMedium)
                height: Theme.itemSizeExtraSmall
                highlightedColor: "transparent"
                onClicked: row.picked(row.options[index])

                Rectangle {
                    anchors.fill: parent
                    radius: height / 2
                    color: choice.on ? Theme.rgba(Theme.highlightBackgroundColor, 0.45)
                                     : Theme.rgba(Theme.primaryColor, choice.down ? 0.2 : 0.08)
                }
                Label {
                    id: choiceText
                    anchors.centerIn: parent
                    text: row.names.length > index ? row.names[index] : String(row.options[index])
                    color: choice.on ? Theme.highlightColor : Theme.primaryColor
                    font.bold: choice.on
                }
            }
        }
    }
}
