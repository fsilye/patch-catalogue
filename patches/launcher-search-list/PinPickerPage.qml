// Launcher Search List: choose an app to pin.
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.0
import Sailfish.Silica 1.0
import Qt.labs.folderlistmodel 2.1
import "DesktopFiles.js" as DesktopFiles

Page {
    id: picker

    property var pinned: []          // .desktop paths already pinned
    signal chosen(string path)

    property var apps: []            // [{ path, name, icon }], sorted by name

    FolderListModel {
        id: files
        folder: "file:///usr/share/applications"
        nameFilters: ["*.desktop"]
        showDirs: false
        onCountChanged: refreshTimer.restart()
    }

    Timer {
        id: refreshTimer
        interval: 100
        onTriggered: {
            var list = []
            for (var i = 0; i < files.count; ++i) {
                var path = files.get(i, "filePath")
                if (picker.pinned.indexOf(path) >= 0) continue
                var info = DesktopFiles.read(path, Qt.locale().name)
                if (info.hidden) continue
                list.push({ path: path, name: info.name, icon: info.icon })
            }
            list.sort(function (a, b) { return a.name.localeCompare(b.name) })
            picker.apps = list
        }
    }

    SilicaListView {
        id: list
        anchors.fill: parent
        model: picker.apps.length

        header: Column {
            width: list.width
            PageHeader { title: "Pin an app" }
            SearchField {
                id: search
                width: parent.width
                placeholderText: "Search apps"
                onTextChanged: list.filterText = text.toLowerCase()
            }
        }
        property string filterText

        delegate: BackgroundItem {
            readonly property var app: picker.apps[index]
            readonly property bool matches: list.filterText === "" || app.name.toLowerCase().indexOf(list.filterText) >= 0
            visible: matches
            height: matches ? Theme.itemSizeMedium : 0
            onClicked: {
                picker.chosen(app.path)
                pageStack.pop()
            }

            AppIcon {
                id: icon
                x: Theme.horizontalPageMargin
                anchors.verticalCenter: parent.verticalCenter
                icon: app.icon
            }
            Label {
                anchors {
                    left: icon.right; leftMargin: Theme.paddingLarge
                    right: parent.right; rightMargin: Theme.horizontalPageMargin
                    verticalCenter: parent.verticalCenter
                }
                text: app.name
                truncationMode: TruncationMode.Fade
                color: highlighted ? Theme.highlightColor : Theme.primaryColor
            }
        }

        ViewPlaceholder {
            enabled: picker.apps.length === 0 && !refreshTimer.running
            text: "No apps found"
        }
        VerticalScrollDecorator {}
    }
}
