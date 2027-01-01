// Launcher Combined 1.9 (Patch Catalogue): the settings front page, after
// the mockup "Launcher Combined · B: settings". All earlier settings are on
// AdvancedPage.qml ("More settings").
import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    ConfigurationGroup {
        id: grid
        path: "/apps/lipstick-jolla-home-qt5/launcherGrid"
        property int columns: 4
        property int rows: 6
        property bool zoomIcons: false
        property bool zoomFonts: false
        property real zoomValue: 1.0
        property bool labelsVisible: true
        property bool folderPreviews: false
    }

    // What the page shows; written to the home screen on Apply
    property int draftColumns
    property int draftRows
    property string draftIcon      // "S", "M", "L", or "" for a size set in More settings
    property bool draftLabels
    property bool draftPreviews

    readonly property var iconScales: ({ "S": 0.85, "M": 1.0, "L": 1.15 })

    function savedIcon() {
        if (!grid.zoomIcons) return "M"
        if (Math.abs(grid.zoomValue - 0.85) < 0.01) return "S"
        if (Math.abs(grid.zoomValue - 1.15) < 0.01) return "L"
        return ""
    }

    function load() {
        draftColumns = grid.columns
        draftRows = grid.rows
        draftIcon = savedIcon()
        draftLabels = grid.labelsVisible
        draftPreviews = grid.folderPreviews
    }

    readonly property bool changed: draftColumns !== grid.columns || draftRows !== grid.rows
                                    || draftIcon !== savedIcon() || draftLabels !== grid.labelsVisible
                                    || draftPreviews !== grid.folderPreviews

    function apply() {
        grid.columns = draftColumns
        grid.rows = draftRows
        if (draftIcon === "M") {
            grid.zoomIcons = false
        } else if (draftIcon !== "") {
            grid.zoomIcons = true
            grid.zoomValue = iconScales[draftIcon]
        }
        grid.labelsVisible = draftLabels
        grid.folderPreviews = draftPreviews
    }

    function reset() {
        draftColumns = 4
        draftRows = 6
        draftIcon = "M"
        draftLabels = true
        draftPreviews = false
    }

    Component.onCompleted: load()
    onStatusChanged: if (status === PageStatus.Activating) load()   // back from More settings

    // Apps shown in the preview: Jolla's own icons, as on a new phone
    readonly property var previewApps: [
        ["phone", "Phone"], ["messaging", "Messages"], ["people", "People"], ["", "Tools"],
        ["camera", "Camera"], ["gallery", "Gallery"], ["clock", "Clock"], ["calendar", "Calendar"],
        ["email", "Mail"], ["notes", "Notes"], ["weather", "Weather"], ["mediaplayer", "Media"],
        ["map", "Maps"], ["store", "Store"], ["file-manager", "Files"], ["settings", "Settings"],
        ["calculator", "Calculator"], ["browser", "Browser"], ["todo", "Tasks"], ["office", "Documents"],
        ["audiorecorder", "Recorder"], ["screenshot", "Screenshots"], ["accounts", "Accounts"],
        ["utility", "Utilities"], ["search", "Search"], ["navigation", "Navigation"],
        ["tutorial", "Tutorial"], ["shell", "Terminal"], ["bookmark", "Bookmarks"], ["weather", "Forecast"],
        ["jolla-apps", "Jolla"], ["system-update", "Updates"], ["lock", "Lock"], ["sat", "SIM"],
        ["package-manager", "Packages"], ["wizard", "Setup"]
    ]
    readonly property var folderApps: ["camera", "gallery", "mediaplayer", "clock"]

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        PullDownMenu {
            MenuItem {
                text: qsTr("More settings")
                onClicked: pageStack.push(Qt.resolvedUrl("AdvancedPage.qml"))
            }
        }

        VerticalScrollDecorator {}

        Column {
            id: column
            width: parent.width

            PageHeader {
                title: "Launcher Combined"
                description: qsTr("Home screen grid")
            }

            // Preview of the portrait grid
            Rectangle {
                id: preview

                readonly property real cellWidth: (width - 2 * Theme.paddingMedium) / page.draftColumns
                readonly property real cellHeight: (height - 2 * Theme.paddingMedium) / page.draftRows
                readonly property real iconSize: Math.min(cellWidth * 0.62, cellHeight * (page.draftLabels ? 0.6 : 0.8))
                                                 * (page.draftIcon !== "" ? page.iconScales[page.draftIcon] : 1.0)

                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                height: Math.round(width * 0.95)
                radius: Theme.paddingLarge
                color: Theme.rgba(Theme.highlightBackgroundColor, 0.12)
                clip: true

                Grid {
                    x: Theme.paddingMedium
                    y: Theme.paddingMedium
                    columns: page.draftColumns

                    Repeater {
                        model: Math.min(page.draftColumns * page.draftRows, page.previewApps.length)

                        Item {
                            readonly property var app: page.previewApps[index]
                            readonly property bool isFolder: app[0] === ""
                            width: preview.cellWidth
                            height: preview.cellHeight

                            Item {
                                id: previewIcon
                                width: preview.iconSize
                                height: preview.iconSize
                                anchors.horizontalCenter: parent.horizontalCenter
                                anchors.verticalCenter: parent.verticalCenter
                                anchors.verticalCenterOffset: page.draftLabels ? -previewName.height / 2 : 0

                                Image {
                                    id: appImage
                                    anchors.fill: parent
                                    visible: !isFolder || !page.draftPreviews
                                    sourceSize { width: width; height: height }
                                    source: "image://theme/icon-launcher-" + (isFolder ? "folder-01" : app[0])
                                }

                                // If this phone lacks the icon
                                Rectangle {
                                    anchors.fill: parent
                                    visible: appImage.visible && appImage.status === Image.Error
                                    radius: width * 0.3
                                    color: Theme.rgba(Theme.primaryColor, 0.2)
                                }

                                // A folder that shows its first four apps
                                Grid {
                                    visible: isFolder && page.draftPreviews
                                    anchors.centerIn: parent
                                    columns: 2
                                    spacing: preview.iconSize * 0.06
                                    Repeater {
                                        model: page.folderApps.length
                                        Image {
                                            width: preview.iconSize * 0.45
                                            height: width
                                            sourceSize { width: width; height: height }
                                            source: "image://theme/icon-launcher-" + page.folderApps[index]
                                        }
                                    }
                                }
                            }

                            Label {
                                id: previewName
                                visible: page.draftLabels
                                anchors.top: previewIcon.bottom
                                anchors.topMargin: Theme.paddingSmall / 2
                                width: parent.width - Theme.paddingSmall
                                anchors.horizontalCenter: parent.horizontalCenter
                                horizontalAlignment: Text.AlignHCenter
                                truncationMode: TruncationMode.Fade
                                font.pixelSize: Theme.fontSizeTiny
                                color: Theme.secondaryColor
                                text: app[1]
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
                text: page.changed
                      ? qsTr("Preview: %1 × %2. Tap Apply to use it on the home screen.").arg(page.draftColumns).arg(page.draftRows)
                      : qsTr("Preview: %1 × %2, as on the home screen now.").arg(page.draftColumns).arg(page.draftRows)
            }

            SectionHeader { text: qsTr("Grid") }

            OptionRow {
                label: qsTr("Columns")
                options: [4, 5, 6]
                current: page.draftColumns
                onPicked: page.draftColumns = value
            }

            OptionRow {
                label: qsTr("Rows")
                options: [5, 6, 7]
                current: page.draftRows
                onPicked: page.draftRows = value
            }

            OptionRow {
                label: qsTr("Icon size")
                options: ["S", "M", "L"]
                current: page.draftIcon
                onPicked: page.draftIcon = value
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                visible: page.draftIcon === "" || grid.zoomFonts
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeExtraSmall
                color: Theme.secondaryColor
                text: page.draftIcon === ""
                      ? qsTr("The icon size was set in More settings (%1 %).").arg(Math.round(grid.zoomValue * 100))
                      : qsTr("\"Change font size\" is on in More settings: app names change size with the icons.")
            }

            SectionHeader { text: qsTr("Icons") }

            TextSwitch {
                text: qsTr("App names")
                description: qsTr("Show the name under each icon")
                checked: page.draftLabels
                onClicked: page.draftLabels = checked
            }

            TextSwitch {
                text: qsTr("Apps in folder icons")
                description: qsTr("A folder shows its first four apps")
                checked: page.draftPreviews
                onClicked: page.draftPreviews = checked
            }

            Item { width: 1; height: Theme.paddingLarge }

            ButtonLayout {
                Button {
                    text: qsTr("Apply")
                    enabled: page.changed
                    onClicked: page.apply()
                }
                Button {
                    text: qsTr("Reset")
                    onClicked: page.reset()
                }
            }
        }
    }
}
