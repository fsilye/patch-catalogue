// Settings page of the Launcher Search List patch, shown in Patches.
// After the Patch Catalogue mockup "Launcher Search List · B: settings".
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0
import "DesktopFiles.js" as DesktopFiles

Page {
    id: page

    ConfigurationGroup {
        id: settings

        path: "/desktop/lipstick-jolla-home-qt5/searchList"
        property bool clearAfterLaunch: true
        property bool focusSearch: false
        property bool showPinned: true
        property int maxPinned: 5
        property string pinned: "[]"   // JSON list of .desktop file paths
        property int rowSize: 0
        property bool boldText: false
    }

    readonly property var pinnedPaths: {
        try {
            var list = JSON.parse(settings.pinned)
            return Array.isArray(list) ? list : []
        } catch (e) {
            return []
        }
    }
    // What the home screen shows: the first maxPinned of them
    readonly property var shownPaths: pinnedPaths.slice(0, settings.maxPinned)

    function info(path) { return DesktopFiles.read(path, Qt.locale().name) }

    function setPinned(list) { settings.pinned = JSON.stringify(list) }
    function unpin(path) { setPinned(pinnedPaths.filter(function (p) { return p !== path })) }
    function move(index, by) {
        var list = pinnedPaths.slice()
        var to = index + by
        if (to < 0 || to >= list.length) return
        var item = list.splice(index, 1)[0]
        list.splice(to, 0, item)
        setPinned(list)
    }
    function pin(path) {
        if (pinnedPaths.indexOf(path) < 0 && shownPaths.length < settings.maxPinned) {
            setPinned(shownPaths.concat([path]))
        }
    }
    function setMax(value) {
        settings.maxPinned = value
        if (pinnedPaths.length > value) setPinned(pinnedPaths.slice(0, value))
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        PullDownMenu {
            MenuItem {
                text: "Unpin all"
                enabled: page.pinnedPaths.length > 0
                onClicked: page.setPinned([])
            }
        }

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width

            PageHeader {
                title: "Launcher Search List"
                description: "App list"
            }

            SectionHeader {
                text: "Pinned apps · " + page.shownPaths.length + " of " + settings.maxPinned
            }

            Repeater {
                model: page.shownPaths.length

                ListItem {
                    id: pinRow
                    readonly property string path: page.shownPaths[index]
                    readonly property var app: page.info(path)
                    contentHeight: Theme.itemSizeSmall
                    menu: ContextMenu {
                        MenuItem {
                            text: "Move up"
                            visible: index > 0
                            onClicked: page.move(index, -1)
                        }
                        MenuItem {
                            text: "Move down"
                            visible: index < page.shownPaths.length - 1
                            onClicked: page.move(index, 1)
                        }
                        MenuItem {
                            text: "Unpin"
                            onClicked: page.unpin(pinRow.path)
                        }
                    }

                    AppIcon {
                        id: pinIcon
                        x: Theme.horizontalPageMargin
                        anchors.verticalCenter: parent.verticalCenter
                        size: Theme.iconSizeSmallPlus
                        icon: pinRow.app.icon
                    }
                    Label {
                        anchors {
                            left: pinIcon.right; leftMargin: Theme.paddingMedium
                            right: unpinButton.left; rightMargin: Theme.paddingSmall
                            verticalCenter: parent.verticalCenter
                        }
                        text: pinRow.app.name
                        truncationMode: TruncationMode.Fade
                        color: pinRow.highlighted ? Theme.highlightColor : Theme.primaryColor
                    }
                    IconButton {
                        id: unpinButton
                        anchors { right: parent.right; rightMargin: Theme.horizontalPageMargin - Theme.paddingMedium; verticalCenter: parent.verticalCenter }
                        icon.source: "image://theme/icon-m-clear"
                        onClicked: page.unpin(pinRow.path)
                    }
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                visible: page.shownPaths.length === 0
                wrapMode: Text.Wrap
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeSmall
                text: "No apps pinned yet. Pin one here, or long-press an app in the app list."
            }

            BackgroundItem {
                visible: page.shownPaths.length < settings.maxPinned
                height: Theme.itemSizeSmall
                onClicked: {
                    var picker = pageStack.push(Qt.resolvedUrl("PinPickerPage.qml"), { pinned: page.pinnedPaths })
                    picker.chosen.connect(page.pin)
                }
                Label {
                    x: Theme.horizontalPageMargin
                    anchors.verticalCenter: parent.verticalCenter
                    text: "+ Pin an app"
                    color: parent.highlighted ? Theme.highlightColor : Theme.secondaryHighlightColor
                }
            }

            OptionRow {
                label: "Most pinned apps"
                options: [5, 6, 7]
                current: settings.maxPinned
                onPicked: page.setMax(value)
            }

            SectionHeader { text: "Search" }

            TextSwitch {
                text: "Clear search after opening"
                description: "The field is empty next time"
                checked: settings.clearAfterLaunch
                onClicked: settings.clearAfterLaunch = checked
            }
            TextSwitch {
                text: "Keyboard opens at once"
                description: "Start typing as soon as the list shows"
                checked: settings.focusSearch
                onClicked: settings.focusSearch = checked
            }
            TextSwitch {
                text: "Show pinned row"
                description: "Hide it for a list only"
                checked: settings.showPinned
                onClicked: settings.showPinned = checked
            }

            SectionHeader { text: "Easy to read" }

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
                onClicked: settings.boldText = checked
            }

            Item { width: 1; height: Theme.paddingLarge }

            // The bottom row, as the home screen draws it
            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Theme.itemSizeLarge
                radius: Theme.paddingLarge
                color: Theme.rgba(Theme.highlightDimmerColor, Theme.opacityHigh)
                opacity: settings.showPinned ? 1.0 : 0.3

                Row {
                    anchors.centerIn: parent
                    spacing: Theme.paddingLarge
                    Repeater {
                        model: page.shownPaths.length
                        AppIcon {
                            size: Math.min(Theme.iconSizeLauncher,
                                           (parent.parent.width - Theme.paddingLarge * (page.shownPaths.length + 1)) / Math.max(1, page.shownPaths.length))
                            icon: page.info(page.shownPaths[index]).icon
                        }
                    }
                }
            }
            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                topPadding: Theme.paddingSmall
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryColor
                text: settings.showPinned ? "The bottom row, as it will look." : "The bottom row is hidden."
            }
        }
    }
}
