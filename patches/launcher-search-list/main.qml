// Settings page of the Launcher Search List patch, shown in Patches.
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    ConfigurationGroup {
        id: settings

        path: "/desktop/lipstick-jolla-home-qt5/searchList"
        property bool clearAfterLaunch: true
        property bool focusSearch: false
        property bool showPinned: true
        property int maxPinned: 5
        property int rowSize: 0
        property bool boldText: false
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column

            width: parent.width

            PageHeader {
                title: "Launcher Search List"
            }

            SectionHeader {
                text: "Easy to read"
            }

            ComboBox {
                label: "Row size"
                description: "Larger rows, icons and text in the app list."
                currentIndex: Math.max(0, Math.min(2, settings.rowSize))
                menu: ContextMenu {
                    MenuItem { text: "Normal" }
                    MenuItem { text: "Large" }
                    MenuItem { text: "Extra large" }
                }
                onCurrentIndexChanged: settings.rowSize = currentIndex
            }

            TextSwitch {
                text: "Bold text"
                description: "App names, the search field and the last row in bold."
                checked: settings.boldText
                onCheckedChanged: settings.boldText = checked
            }

            SectionHeader {
                text: "Search"
            }

            TextSwitch {
                text: "Keyboard at once"
                description: "Put the cursor in the search field when the app list opens."
                checked: settings.focusSearch
                onCheckedChanged: settings.focusSearch = checked
            }

            TextSwitch {
                text: "Clear the search after opening an app"
                checked: settings.clearAfterLaunch
                onCheckedChanged: settings.clearAfterLaunch = checked
            }

            SectionHeader {
                text: "Pinned apps"
            }

            TextSwitch {
                text: "Show the pinned row"
                description: "Long-press an app in the list to pin or unpin it."
                checked: settings.showPinned
                onCheckedChanged: settings.showPinned = checked
            }

            Slider {
                width: parent.width
                enabled: settings.showPinned
                minimumValue: 1
                maximumValue: 7
                stepSize: 1
                value: settings.maxPinned
                valueText: value
                label: "Most pinned apps"
                onReleased: settings.maxPinned = value
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Unpin all"
                onClicked: settings.pinned = "[]"
            }
        }
    }
}
