/*
 * Cover shape (experiment) - settings page in Patches
 * Copyright (c) 2027, Frank Paul Silye
 * SPDX-License-Identifier: BSD-3-Clause
 */

import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    // Read by the app switcher and by Silica's CoverWindow.qml in every app
    ConfigurationValue {
        id: shapeConfig
        key: "/desktop/lipstick-jolla-home-qt5/coverShape/shape"
        defaultValue: "standard"
    }

    // anything unknown or unset is the stock look
    readonly property string saved: ["standard", "square", "wide", "big"].indexOf(shapeConfig.value) >= 0 ? shapeConfig.value : "standard"
    property string draft
    readonly property bool changed: draft !== saved
    Component.onCompleted: draft = saved

    readonly property var shapes: [
        ["standard", "Standard"], ["square", "Square"], ["wide", "Wide"], ["big", "One big"]
    ]
    readonly property var hints: ({
        "standard": "Standard: the tall covers Sailfish OS has today.",
        "square": "Square: twice as many covers per screen, less room on each.",
        "wide": "Wide: one cover across the width, easy to read.",
        "big": "One big: the first cover as a square across the screen, drawn twice as large; the others tall below. Scroll for more."
    })

    // Preview, as the switcher lays the covers out (made-up example covers)
    readonly property var previewApps: [["Clock", "14:05", "Alarm 07:00"], ["Music", "Track title", "Artist name"],
                                        ["Mail", "3", "unread"], ["Weather", "-4°", "Light snow"],
                                        ["Messages", "2", "new"], ["Notes", "Shopping", "5 items"]]
    readonly property real previewWidth: width - 2 * Theme.horizontalPageMargin - 2 * Theme.paddingMedium
    readonly property real cell: (previewWidth - Theme.paddingSmall) / 2

    function coverWidth(i) {
        if (draft === "wide" || (draft === "big" && i === 0)) return previewWidth
        return cell
    }
    function coverHeight(i) {
        if (draft === "big" && i === 0) return previewWidth * 0.6   // cut to fit the preview
        if (draft === "square") return cell
        if (draft === "wide") return cell * 0.55
        return cell * Theme.coverSizeLarge.height / Theme.coverSizeLarge.width
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width

            PageHeader {
                title: "Cover shape"
                description: "App covers · experiment"
            }

            Rectangle {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Math.round(width * 0.9)
                radius: Theme.paddingLarge
                color: Theme.rgba(Theme.highlightBackgroundColor, 0.12)
                clip: true

                Flow {
                    x: Theme.paddingMedium
                    y: Theme.paddingMedium
                    width: page.previewWidth
                    spacing: Theme.paddingSmall

                    Repeater {
                        model: page.draft === "square" ? 6 : (page.draft === "big" ? 3 : 4)

                        Rectangle {
                            width: page.coverWidth(index)
                            height: page.coverHeight(index)
                            radius: Theme.paddingSmall
                            color: Theme.rgba(Theme.highlightBackgroundColor, 0.3)

                            Column {
                                anchors { left: parent.left; right: parent.right; top: parent.top; margins: Theme.paddingSmall }
                                spacing: Theme.paddingSmall / 2
                                Label {
                                    width: parent.width
                                    text: page.previewApps[index][0]
                                    font.pixelSize: Theme.fontSizeTiny
                                    color: Theme.secondaryColor
                                    truncationMode: TruncationMode.Fade
                                }
                                Label {
                                    width: parent.width
                                    text: page.previewApps[index][1]
                                    font.pixelSize: page.draft === "big" && index === 0 ? Theme.fontSizeExtraLarge : Theme.fontSizeMedium
                                    truncationMode: TruncationMode.Fade
                                }
                                Label {
                                    width: parent.width
                                    text: page.previewApps[index][2]
                                    font.pixelSize: Theme.fontSizeTiny
                                    color: Theme.highlightColor
                                    truncationMode: TruncationMode.Fade
                                }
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
                text: page.hints[page.draft] || ""
            }

            SectionHeader { text: "Shape" }

            Flow {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                spacing: Theme.paddingSmall

                Repeater {
                    model: page.shapes

                    BackgroundItem {
                        id: choice
                        readonly property bool on: page.draft === modelData[0]
                        width: (parent.width - 3 * parent.spacing) / 4
                        height: Theme.itemSizeSmall
                        highlightedColor: "transparent"
                        onClicked: page.draft = modelData[0]

                        Rectangle {
                            anchors.fill: parent
                            radius: height / 2
                            color: choice.on ? Theme.rgba(Theme.highlightBackgroundColor, 0.45)
                                             : Theme.rgba(Theme.primaryColor, choice.down ? 0.2 : 0.08)
                        }
                        Label {
                            anchors.centerIn: parent
                            width: parent.width - Theme.paddingSmall
                            horizontalAlignment: Text.AlignHCenter
                            text: modelData[1]
                            font.pixelSize: Theme.fontSizeSmall
                            fontSizeMode: Text.HorizontalFit
                            color: choice.on ? Theme.highlightColor : Theme.primaryColor
                            font.bold: choice.on
                        }
                    }
                }
            }

            SectionHeader { text: "Good to know" }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryHighlightColor
                text: "Apps draw their cover when they start. Close and open an app again to see its new shape; a restart of the phone changes them all.\n\nCovers made for the tall shape can be cut off or look cramped. Android apps may keep their old look.\n\nTurn off Force Cover size before you turn this on: both change the app switcher."
            }

            Item { width: 1; height: Theme.paddingLarge }

            ButtonLayout {
                Button {
                    text: "Apply"
                    enabled: page.changed
                    onClicked: shapeConfig.value = page.draft
                }
                Button {
                    text: "Reset"
                    onClicked: page.draft = "standard"
                }
            }
        }
    }
}
