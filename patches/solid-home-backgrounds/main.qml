// Settings page of the Solid Home Backgrounds patch, shown in Patches.
// Copyright (c) 2027, Frank Paul Silye
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick 2.0
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    ConfigurationGroup {
        id: settings

        path: "/desktop/lipstick-jolla-home-qt5/solidBackgrounds"
        property bool menus: true
        property bool home: true
        property real strength: 1.0
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        Column {
            id: column

            width: parent.width
            spacing: Theme.paddingMedium

            PageHeader {
                title: "Solid Home Backgrounds"
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                wrapMode: Text.Wrap
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeSmall
                text: "Takes away the see-through, blurred wallpaper behind text on the home screen, so text is easier to read. Changes show at once."
            }

            TextSwitch {
                text: "Menus and app grid"
                description: "Top menu, app grid, folders and system dialogs get a solid background."
                checked: settings.menus
                onCheckedChanged: settings.menus = checked
            }

            TextSwitch {
                text: "Events and app switcher"
                description: "The wallpaper is covered by a colour of the ambience while Events or the app switcher is shown."
                checked: settings.home
                onCheckedChanged: settings.home = checked
            }

            Slider {
                width: parent.width
                minimumValue: 0.5
                maximumValue: 1.0
                stepSize: 0.05
                value: settings.strength
                valueText: Math.round(value * 100) + " %"
                label: "How solid"
                onReleased: settings.strength = value
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                text: "Reset"
                onClicked: {
                    settings.menus = true
                    settings.home = true
                    settings.strength = 1.0
                }
            }
        }
    }
}
