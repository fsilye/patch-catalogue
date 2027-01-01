/*
 * Force Cover size: settings page in Patches, after the Patch Catalogue
 * mockup "Force Cover size · B: settings".
 * Copyright (C) 2027 Frank Paul Silye
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 */

import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    // The same settings as Settings > Look and feel > Icon and Cover > Application switcher
    ConfigurationGroup {
        id: switcherSettings
        path: "/desktop/lipstick-jolla-home-qt5/homescreenSwitcher"
        property string coverSize: "large"      // "dynamic", "small" or "large"
        property bool alwaysStickStatusBar: false
    }

    property string draftSize
    property bool draftStick
    property int openApps: 5                    // preview only

    readonly property bool changed: draftSize !== switcherSettings.coverSize
                                    || draftStick !== switcherSettings.alwaysStickStatusBar

    function load() {
        draftSize = switcherSettings.coverSize
        draftStick = switcherSettings.alwaysStickStatusBar
    }
    function apply() {
        switcherSettings.coverSize = draftSize
        switcherSettings.alwaysStickStatusBar = draftStick
    }
    function reset() {
        draftSize = "large"
        draftStick = false
    }
    Component.onCompleted: load()

    // As SwitcherGrid counts them on this phone (about: it leaves out margins)
    readonly property int largeColumns: Math.max(1, Math.floor((Screen.width + Theme.paddingLarge) / (Theme.coverSizeLarge.width + Theme.paddingLarge)))
    readonly property int smallColumns: Math.max(1, Math.floor((Screen.width + Theme.paddingLarge) / (Theme.coverSizeSmall.width + Theme.paddingLarge)))
    readonly property int largeRows: Math.max(1, Math.floor(Screen.height / Theme.coverSizeLarge.height))
    readonly property bool previewLarge: draftSize === "large"
                                         || (draftSize === "dynamic" && openApps <= largeColumns * largeRows)

    readonly property var previewApps: ["Messages", "Music", "Weather", "Mail", "Clock", "Maps", "Notes", "Files", "Gallery", "Camera", "People", "Browser"]
    readonly property var previewColours: ["#3d6d8f", "#7a4f8f", "#3f7f6a", "#8f6a3d", "#4f5f8f", "#5f8f4f", "#6a6a3d", "#3d7f8f", "#8f4f5f", "#5f4f8f", "#4f8f7f", "#8f7a3d"]

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width

            PageHeader {
                title: "Force Cover size"
                description: "App switcher"
            }

            // Preview of the switcher
            Rectangle {
                id: preview

                readonly property real scaleToScreen: width / Screen.width
                readonly property int columns: page.previewLarge ? page.largeColumns : page.smallColumns
                readonly property size cover: page.previewLarge ? Theme.coverSizeLarge : Theme.coverSizeSmall

                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Math.round(width * 0.8)
                radius: Theme.paddingLarge
                color: Theme.rgba(Theme.highlightBackgroundColor, 0.12)
                clip: true

                Item {
                    id: previewBar
                    x: Theme.paddingMedium
                    width: parent.width - 2 * x
                    height: Theme.itemSizeExtraSmall * 0.6

                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        text: Qt.formatTime(new Date(), "hh:mm")
                        font.pixelSize: Theme.fontSizeTiny
                        color: Theme.secondaryColor
                    }
                    Label {
                        anchors { right: parent.right; verticalCenter: parent.verticalCenter }
                        text: page.openApps + " apps open"
                        font.pixelSize: Theme.fontSizeTiny
                        color: Theme.secondaryColor
                    }
                }

                Grid {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: previewBar.bottom
                    columns: preview.columns
                    spacing: Theme.paddingLarge * preview.scaleToScreen

                    Repeater {
                        model: page.openApps

                        Rectangle {
                            width: preview.cover.width * preview.scaleToScreen
                            height: preview.cover.height * preview.scaleToScreen
                            radius: Theme.paddingSmall
                            color: page.previewColours[index % page.previewColours.length]

                            Label {
                                anchors { left: parent.left; right: parent.right; bottom: parent.bottom; margins: Theme.paddingSmall }
                                text: page.previewApps[index % page.previewApps.length]
                                font.pixelSize: page.previewLarge ? Theme.fontSizeExtraSmall : Theme.fontSizeTiny
                                truncationMode: TruncationMode.Fade
                                color: "white"
                            }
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
                text: page.draftSize === "large"
                      ? "Large: " + page.largeColumns * page.largeRows + " covers per screen, scroll for more."
                      : page.draftSize === "small"
                        ? "Small: more covers per screen, less to read on each."
                        : "Automatic: large with up to " + page.largeColumns * page.largeRows + " apps open, small with more. Change the number of open apps below to see it."
            }

            Slider {
                width: parent.width
                label: "Apps open in the preview"
                minimumValue: 1
                maximumValue: 12
                stepSize: 1
                value: page.openApps
                valueText: value
                onValueChanged: page.openApps = value
            }

            SectionHeader { text: "Cover size" }

            Row {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                spacing: Theme.paddingSmall

                Repeater {
                    model: [["small", "Small"], ["large", "Large"], ["dynamic", "Automatic"]]

                    BackgroundItem {
                        id: sizeChoice
                        readonly property bool on: page.draftSize === modelData[0]
                        width: (parent.width - 2 * parent.spacing) / 3
                        height: Theme.itemSizeSmall
                        highlightedColor: "transparent"
                        onClicked: page.draftSize = modelData[0]

                        Rectangle {
                            anchors.fill: parent
                            radius: height / 2
                            color: sizeChoice.on ? Theme.rgba(Theme.highlightBackgroundColor, 0.45)
                                                 : Theme.rgba(Theme.primaryColor, sizeChoice.down ? 0.2 : 0.08)
                        }
                        Label {
                            anchors.centerIn: parent
                            text: modelData[1]
                            color: sizeChoice.on ? Theme.highlightColor : Theme.primaryColor
                            font.bold: sizeChoice.on
                        }
                    }
                }
            }

            SectionHeader { text: "Status bar" }

            TextSwitch {
                text: "Keep the status bar on top in Events too"
                description: "The switcher always keeps the clock and battery on top; this keeps them in the Events view as well."
                checked: page.draftStick
                onClicked: page.draftStick = checked
            }

            Item { width: 1; height: Theme.paddingLarge }

            ButtonLayout {
                Button {
                    text: "Apply"
                    enabled: page.changed
                    onClicked: page.apply()
                }
                Button {
                    text: "Reset"
                    onClicked: page.reset()
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                topPadding: Theme.paddingLarge
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryColor
                text: "With the package sailfishos-settings-icon-and-cover-size the same settings are also in Settings > Look and feel > Icon and Cover > Application switcher."
            }
        }
    }
}
