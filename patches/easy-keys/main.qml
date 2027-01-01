// Settings page of the Easy Keys patch, shown in Patches.
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    ConfigurationGroup {
        id: settings

        path: "/sailfish/text_input/easy_keys"
        property int keySize: 1
        property bool boldLetters: true
        property bool highContrast: true
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column

            width: parent.width

            PageHeader {
                title: "Easy Keys"
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                wrapMode: Text.Wrap
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeSmall
                text: "Larger keys and letters and high contrast for the Sailfish OS keyboard. Changes show the next time the keyboard opens, or at once if it is open."
            }

            ComboBox {
                label: "Key size"
                description: "Taller keys and larger letters. The keyboard takes more of the screen."
                currentIndex: Math.max(0, Math.min(2, settings.keySize))
                menu: ContextMenu {
                    MenuItem { text: "Normal" }
                    MenuItem { text: "Large" }
                    MenuItem { text: "Extra large" }
                }
                onCurrentIndexChanged: settings.keySize = currentIndex
            }

            TextSwitch {
                text: "Bold letters"
                checked: settings.boldLetters
                onCheckedChanged: settings.boldLetters = checked
            }

            TextSwitch {
                text: "High contrast"
                description: "A solid black background (white with a light ambience) and a visible edge on every key."
                checked: settings.highContrast
                onCheckedChanged: settings.highContrast = checked
            }

            TextField {
                width: parent.width
                label: "Try the keyboard here"
                placeholderText: "Try the keyboard here"
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Back to the normal keyboard"
                onClicked: {
                    settings.keySize = 0
                    settings.boldLetters = false
                    settings.highContrast = false
                }
            }
        }
    }
}
