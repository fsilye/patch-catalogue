// Launcher Combined: all settings. Moved here from main.qml in 1.9 (Patch
// Catalogue); qsTranslate("main", ...) keeps the old translations working.
import QtQuick 2.0
import Sailfish.Silica 1.0
import org.nemomobile.configuration 1.0

Page {
    id: page

    ConfigurationGroup {
        id: launcherLayerSettings
        path: "/apps/lipstick-jolla-home-qt5/launcherLayer"
        property bool glassBackground: true
        property bool themedBackgroundColor: true
        property real backgroundOpacity: 0.9
    }

    ConfigurationGroup {
        id: launcherGridSettings
        path: "/apps/lipstick-jolla-home-qt5/launcherGrid"
        property int columns: 4
        property int rows: 6
        property int lcolumns: 4
        property int lrows: 4
        property bool editLabelVisible: true
        property bool zoomIcons: false
        property bool zoomFonts: false
        property real zoomValue: 1.0
    }

    ConfigurationGroup {
        id: launcherSettings
        path: "/apps/lipstick-jolla-home-qt5/launcher"
        property bool freeScroll: true
        property bool useScroll: true
    }
    
    ConfigurationGroup {
        id: appGridSettings
        path: "/apps/jolla-settings/applicationsPage"
        property bool applicationsSettings: false
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: content.height

        VerticalScrollDecorator {}

        Column {
            id: content
            width: parent.width
            spacing: Theme.paddingLarge

            PageHeader {
                title: qsTranslate("main", "Launcher settings")
            }

            SectionHeader {
                text: qsTranslate("main", "Grid portrait")
            }

            Slider {
                width: parent.width
                label: qsTranslate("main", "Columns count")
                maximumValue: 10
                minimumValue: 2
                stepSize: 1
                value: launcherGridSettings.columns
                valueText: value

                onReleased: launcherGridSettings.columns = Math.round(value)
            }

            Slider {
                width: parent.width
                label: qsTranslate("main", "Rows count")
                maximumValue: 10
                minimumValue: 2
                stepSize: 1
                value: launcherGridSettings.rows
                valueText: value

                onValueChanged: launcherGridSettings.rows = Math.round(value)
            }

            SectionHeader {
                text: qsTranslate("main", "Grid landscape")
            }

            Slider {
                width: parent.width
                label: qsTranslate("main", "Columns count")
                maximumValue: 10
                minimumValue: 2
                stepSize: 1
                value: launcherGridSettings.lcolumns
                valueText: value

                onReleased: launcherGridSettings.lcolumns = Math.round(value)
            }

            Slider {
                width: parent.width
                label: qsTranslate("main", "Rows count")
                maximumValue: 10
                minimumValue: 2
                stepSize: 1
                value: launcherGridSettings.lrows
                valueText: value

                onValueChanged: launcherGridSettings.lrows = Math.round(value)
            }

            SectionHeader {
                text: qsTranslate("main", "Common")
            }

            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Change font size")
                checked: launcherGridSettings.zoomFonts
                onClicked: launcherGridSettings.zoomFonts = checked
            }

            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Change icons size")
                checked: launcherGridSettings.zoomIcons
                onClicked: launcherGridSettings.zoomIcons = checked
            }

            Slider {
                width: parent.width
                label: qsTranslate("main", "Zoom value")
                maximumValue: 200
                minimumValue: 40
                stepSize: 1
                value: launcherGridSettings.zoomValue * 100
                valueText: parseInt(value) + "%"

                onValueChanged: launcherGridSettings.zoomValue = value / 100.0
            }

            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Show labels in edit mode")
                checked: launcherGridSettings.editLabelVisible
                onClicked: launcherGridSettings.editLabelVisible = checked
            }

            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Scroll without pages")
                checked: launcherSettings.freeScroll
                onClicked: launcherSettings.freeScroll = checked
            }

            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Show scrollbar")
                checked: launcherSettings.useScroll
                visible: launcherSettings.freeScroll
                onClicked: launcherSettings.useScroll = checked
            }

            SectionHeader {
                text: qsTranslate("main", "Background")
            }

            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Use themed background")
                checked: launcherLayerSettings.glassBackground
                onClicked: launcherLayerSettings.glassBackground = checked
            }

            TextSwitch {
                visible: !launcherLayerSettings.glassBackground
                width: parent.width
                text: qsTranslate("main", "Use system color background")
                checked: launcherLayerSettings.themedBackgroundColor
                onClicked: launcherLayerSettings.themedBackgroundColor = checked
            }

            Slider {
                width: parent.width
                label: qsTranslate("main", "Background opacity")
                maximumValue: 100
                minimumValue: 0
                stepSize: 1
                value: launcherLayerSettings.backgroundOpacity * 100
                valueText: parseInt(value) + "%"

                onValueChanged: launcherLayerSettings.backgroundOpacity = value / 100.0
            }
            
            SectionHeader {
                text: qsTranslate("main", "AppGrid in Settings")
            }
            
            TextSwitch {
                width: parent.width
                text: qsTranslate("main", "Apply changes in AppGrid Settings")
                checked: appGridSettings.applicationsSettings
                onClicked: appGridSettings.applicationsSettings = checked
            }
        }
    }
}
