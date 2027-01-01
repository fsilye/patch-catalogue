// Settings page of the Colour Filter patch, shown in Patches.
// SPDX-FileCopyrightText: 2027 Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    readonly property var modeNames: ["Off", "Invert colours", "Invert, keep colours", "Shades of grey"]
    property int tryingMode: -1      // the mode being tried, -1 if none
    property int secondsLeft

    function tryMode(mode) {
        settings.trial = true
        settings.mode = mode
        tryingMode = mode
        secondsLeft = 15
        tryTimer.restart()
    }

    function keep() {
        settings.trial = false
        tryTimer.stop()
        tryingMode = -1
    }

    ConfigurationGroup {
        id: settings

        path: "/desktop/lipstick-jolla-home-qt5/colorFilter"
        property int mode: 0
        // While true, the home screen turns the filter off after 15 s,
        // even if this page is closed
        property bool trial: false
    }

    // Only the countdown on this page; the home screen does the turning off
    Timer {
        id: tryTimer

        interval: 1000
        repeat: true
        onTriggered: {
            page.secondsLeft -= 1
            if (page.secondsLeft <= 0) {
                stop()
                page.tryingMode = -1
            }
        }
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column

            width: parent.width

            PageHeader {
                title: "Colour Filter"
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                wrapMode: Text.Wrap
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeSmall
                text: "An experiment: the whole screen, apps included, drawn through a colour filter. It may make the phone slower and use more battery. Try a filter first: it turns itself off after 15 seconds unless you keep it."
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                topPadding: Theme.paddingLarge
                bottomPadding: Theme.paddingLarge
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeLarge
                color: Theme.highlightColor
                text: page.tryingMode >= 0
                      ? page.modeNames[page.tryingMode] + ": off in " + page.secondsLeft + " s"
                      : "Now: " + (settings.mode >= 0 && settings.mode <= 3 ? page.modeNames[settings.mode] : "Off")
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                visible: page.tryingMode >= 0
                preferredWidth: Theme.buttonWidthLarge
                text: "Keep it"
                onClicked: page.keep()
            }

            SectionHeader {
                text: "Try a filter"
            }

            Repeater {
                model: 3

                BackgroundItem {
                    width: column.width
                    height: Theme.itemSizeMedium
                    onClicked: page.tryMode(index + 1)

                    Label {
                        x: Theme.horizontalPageMargin
                        width: parent.width - 2 * x
                        anchors.verticalCenter: parent.verticalCenter
                        text: page.modeNames[index + 1]
                        font.pixelSize: Theme.fontSizeLarge
                        color: settings.mode === index + 1 || parent.highlighted
                               ? Theme.highlightColor : Theme.primaryColor
                    }
                }
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                preferredWidth: Theme.buttonWidthLarge
                text: "Turn off"
                onClicked: {
                    page.keep()
                    settings.mode = 0
                }
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                topPadding: Theme.paddingLarge
                wrapMode: Text.Wrap
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeExtraSmall
                text: "If the screen is hard to use, turn it off from a computer over SSH:\ndconf write /desktop/lipstick-jolla-home-qt5/colorFilter/mode 0"
            }
        }
    }
}
