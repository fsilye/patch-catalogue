// Custom Lockscreen by staple, GPL-3.0-only.
// Modified in 2027 by Frank Paul Silye for Patch Catalogue: "Easy to read"
// presets, and a way back to the settings from before a preset.
import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0

Page {
    id: page

    // Every setting the presets change, to save and bring them back
    readonly property var presetConfigs: [
        overallScale, overallOpacity, overallColorMode, overallCustomColor,
        clockVisible, clockScale, clockOpacity, clockColorMode, clockCustomColor, clockFontWeight,
        weekdayVisible, weekdayScale, weekdayOpacity, weekdayColorMode, weekdayCustomColor,
        dateVisible, dateScale, dateOpacity, dateColorMode, dateCustomColor,
        weatherScale, weatherOpacity, weatherColorMode, weatherCustomColor
    ]

    // Easy to read: everything fully visible, in one strong colour, larger,
    // and a bold clock. Only values the section pages offer themselves.
    function applyEasyToRead(color) {
        if (easySaved.value === "") {
            var saved = {}
            for (var i = 0; i < presetConfigs.length; ++i) {
                var v = presetConfigs[i].value
                // Colours come as colour objects, which JSON keeps as {}
                saved[presetConfigs[i].key] = (typeof v === "object" && v !== null) ? String(v) : v
            }
            easySaved.value = JSON.stringify(saved)
        }

        overallScale.value = 100
        overallOpacity.value = 100
        overallColorMode.value = 2
        overallCustomColor.value = color

        clockVisible.value = true
        clockScale.value = 130
        clockOpacity.value = 100
        clockColorMode.value = 2
        clockCustomColor.value = color
        clockFontWeight.value = 75

        weekdayVisible.value = true
        weekdayScale.value = 150
        weekdayOpacity.value = 100
        weekdayColorMode.value = 2
        weekdayCustomColor.value = color

        dateVisible.value = true
        dateScale.value = 150
        dateOpacity.value = 100
        dateColorMode.value = 2
        dateCustomColor.value = color

        weatherScale.value = 130
        weatherOpacity.value = 100
        weatherColorMode.value = 2
        weatherCustomColor.value = color
    }

    function undoEasyToRead() {
        var saved
        try {
            saved = JSON.parse(easySaved.value)
        } catch (e) {
            saved = null
        }
        if (saved) {
            for (var i = 0; i < presetConfigs.length; ++i) {
                var key = presetConfigs[i].key
                if (saved.hasOwnProperty(key)) {
                    presetConfigs[i].value = saved[key]
                }
            }
        }
        easySaved.value = ""
    }

    ConfigurationValue {
        id: easySaved
        // The settings from before the first preset, as JSON; "" if none
        key: "/apps/patchmanager/lockscreen_customization/easy/saved"
        defaultValue: ""
    }

    function resetAll() {
        overallScale.value = 100
        overallOpacity.value = 100
        overallColorMode.value = 0
        overallCustomColor.value = "#ffffff"
        overallAlignment.value = 1
        overallVerticalOffset.value = 0
        overallHorizontalOffset.value = 0

        clockVisible.value = true
        clockShowSeconds.value = false
        clockScale.value = 100
        clockOpacity.value = 100
        clockColorMode.value = 0
        clockCustomColor.value = "#ffffff"
        clockFontFamily.value = ""
        clockFontWeight.value = 50
        clockLetterSpacing.value = 0
        clockHorizontalOffset.value = 0
        clockTopMargin.value = 0

        weekdayVisible.value = true
        weekdayScale.value = 100
        weekdayOpacity.value = 100
        weekdayColorMode.value = 0
        weekdayCustomColor.value = "#ffffff"
        weekdayTopMargin.value = 0

        dateVisible.value = true
        dateScale.value = 100
        dateOpacity.value = 100
        dateColorMode.value = 0
        dateCustomColor.value = "#ffffff"
        dateTopMargin.value = 0

        weatherVisible.value = true
        weatherScale.value = 100
        weatherOpacity.value = 100
        weatherColorMode.value = 0
        weatherCustomColor.value = "#ffffff"
        weatherTopMargin.value = 0

        emergencyVisible.value = false
        emergencyText.value = ""
        emergencyScale.value = 100
        emergencyOpacity.value = 100
        emergencyColorMode.value = 0
        emergencyCustomColor.value = "#ffffff"
        emergencyAlignment.value = 1
        emergencyHorizontalOffset.value = 0
        emergencyVerticalOffset.value = 0
    }

    ConfigurationValue {
        id: overallScale
        key: "/apps/patchmanager/lockscreen_customization/overall/scale"
        defaultValue: 100
    }

    ConfigurationValue {
        id: overallOpacity
        key: "/apps/patchmanager/lockscreen_customization/overall/opacity"
        defaultValue: 100
    }

    ConfigurationValue {
        id: overallColorMode
        key: "/apps/patchmanager/lockscreen_customization/overall/color_mode"
        defaultValue: 0
    }

    ConfigurationValue {
        id: overallCustomColor
        key: "/apps/patchmanager/lockscreen_customization/overall/custom_color"
        defaultValue: "#ffffff"
    }

    ConfigurationValue {
        id: overallAlignment
        key: "/apps/patchmanager/lockscreen_customization/overall/alignment"
        defaultValue: 1
    }

    ConfigurationValue {
        id: overallVerticalOffset
        key: "/apps/patchmanager/lockscreen_customization/overall/vertical_offset"
        defaultValue: 0
    }

    ConfigurationValue {
        id: overallHorizontalOffset
        key: "/apps/patchmanager/lockscreen_customization/overall/horizontal_offset"
        defaultValue: 0
    }

    ConfigurationValue {
        id: clockVisible
        key: "/apps/patchmanager/lockscreen_customization/clock/visible"
        defaultValue: true
    }

    ConfigurationValue {
        id: clockShowSeconds
        key: "/apps/patchmanager/lockscreen_customization/clock/show_seconds"
        defaultValue: false
    }

    ConfigurationValue {
        id: clockScale
        key: "/apps/patchmanager/lockscreen_customization/clock/scale"
        defaultValue: 100
    }

    ConfigurationValue {
        id: clockOpacity
        key: "/apps/patchmanager/lockscreen_customization/clock/opacity"
        defaultValue: 100
    }

    ConfigurationValue {
        id: clockColorMode
        key: "/apps/patchmanager/lockscreen_customization/clock/color_mode"
        defaultValue: 0
    }

    ConfigurationValue {
        id: clockCustomColor
        key: "/apps/patchmanager/lockscreen_customization/clock/custom_color"
        defaultValue: "#ffffff"
    }

    ConfigurationValue {
        id: clockTopMargin
        key: "/apps/patchmanager/lockscreen_customization/clock/top_margin"
        defaultValue: 0
    }

    ConfigurationValue {
        id: clockHorizontalOffset
        key: "/apps/patchmanager/lockscreen_customization/clock/horizontal_offset"
        defaultValue: 0
    }

    ConfigurationValue {
        id: clockFontFamily
        key: "/apps/patchmanager/lockscreen_customization/clock/font_family"
        defaultValue: ""
    }

    ConfigurationValue {
        id: clockFontWeight
        key: "/apps/patchmanager/lockscreen_customization/clock/font_weight"
        defaultValue: 50
    }

    ConfigurationValue {
        id: clockLetterSpacing
        key: "/apps/patchmanager/lockscreen_customization/clock/letter_spacing"
        defaultValue: 0
    }

    ConfigurationValue {
        id: weekdayVisible
        key: "/apps/patchmanager/lockscreen_customization/weekday/visible"
        defaultValue: true
    }

    ConfigurationValue {
        id: weekdayScale
        key: "/apps/patchmanager/lockscreen_customization/weekday/scale"
        defaultValue: 100
    }

    ConfigurationValue {
        id: weekdayOpacity
        key: "/apps/patchmanager/lockscreen_customization/weekday/opacity"
        defaultValue: 100
    }

    ConfigurationValue {
        id: weekdayColorMode
        key: "/apps/patchmanager/lockscreen_customization/weekday/color_mode"
        defaultValue: 0
    }

    ConfigurationValue {
        id: weekdayCustomColor
        key: "/apps/patchmanager/lockscreen_customization/weekday/custom_color"
        defaultValue: "#ffffff"
    }

    ConfigurationValue {
        id: weekdayTopMargin
        key: "/apps/patchmanager/lockscreen_customization/weekday/top_margin"
        defaultValue: 0
    }

    ConfigurationValue {
        id: dateVisible
        key: "/apps/patchmanager/lockscreen_customization/date/visible"
        defaultValue: true
    }

    ConfigurationValue {
        id: dateScale
        key: "/apps/patchmanager/lockscreen_customization/date/scale"
        defaultValue: 100
    }

    ConfigurationValue {
        id: dateOpacity
        key: "/apps/patchmanager/lockscreen_customization/date/opacity"
        defaultValue: 100
    }

    ConfigurationValue {
        id: dateColorMode
        key: "/apps/patchmanager/lockscreen_customization/date/color_mode"
        defaultValue: 0
    }

    ConfigurationValue {
        id: dateCustomColor
        key: "/apps/patchmanager/lockscreen_customization/date/custom_color"
        defaultValue: "#ffffff"
    }

    ConfigurationValue {
        id: dateTopMargin
        key: "/apps/patchmanager/lockscreen_customization/date/top_margin"
        defaultValue: 0
    }

    ConfigurationValue {
        id: weatherVisible
        key: "/apps/patchmanager/lockscreen_customization/weather/visible"
        defaultValue: true
    }

    ConfigurationValue {
        id: weatherScale
        key: "/apps/patchmanager/lockscreen_customization/weather/scale"
        defaultValue: 100
    }

    ConfigurationValue {
        id: weatherOpacity
        key: "/apps/patchmanager/lockscreen_customization/weather/opacity"
        defaultValue: 100
    }

    ConfigurationValue {
        id: weatherColorMode
        key: "/apps/patchmanager/lockscreen_customization/weather/color_mode"
        defaultValue: 0
    }

    ConfigurationValue {
        id: weatherCustomColor
        key: "/apps/patchmanager/lockscreen_customization/weather/custom_color"
        defaultValue: "#ffffff"
    }

    ConfigurationValue {
        id: weatherTopMargin
        key: "/apps/patchmanager/lockscreen_customization/weather/top_margin"
        defaultValue: 0
    }

    ConfigurationValue {
        id: emergencyVisible
        key: "/apps/patchmanager/lockscreen_customization/emergency/visible"
        defaultValue: false
    }

    ConfigurationValue {
        id: emergencyText
        key: "/apps/patchmanager/lockscreen_customization/emergency/text"
        defaultValue: ""
    }

    ConfigurationValue {
        id: emergencyScale
        key: "/apps/patchmanager/lockscreen_customization/emergency/scale"
        defaultValue: 100
    }

    ConfigurationValue {
        id: emergencyOpacity
        key: "/apps/patchmanager/lockscreen_customization/emergency/opacity"
        defaultValue: 100
    }

    ConfigurationValue {
        id: emergencyColorMode
        key: "/apps/patchmanager/lockscreen_customization/emergency/color_mode"
        defaultValue: 0
    }

    ConfigurationValue {
        id: emergencyCustomColor
        key: "/apps/patchmanager/lockscreen_customization/emergency/custom_color"
        defaultValue: "#ffffff"
    }

    ConfigurationValue {
        id: emergencyAlignment
        key: "/apps/patchmanager/lockscreen_customization/emergency/alignment"
        defaultValue: 1
    }

    ConfigurationValue {
        id: emergencyHorizontalOffset
        key: "/apps/patchmanager/lockscreen_customization/emergency/horizontal_offset"
        defaultValue: 0
    }

    ConfigurationValue {
        id: emergencyVerticalOffset
        key: "/apps/patchmanager/lockscreen_customization/emergency/vertical_offset"
        defaultValue: 0
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        VerticalScrollDecorator {}

        PullDownMenu {
            MenuItem {
                text: qsTr("Reset All")
                onClicked: {
                    page.resetAll()
                    easySaved.value = ""
                }
            }
            MenuItem {
                visible: easySaved.value !== ""
                text: qsTr("Undo easy to read")
                onClicked: page.undoEasyToRead()
            }
        }

        Column {
            id: column
            width: parent.width

            PageHeader {
                title: qsTr("Custom Lockscreen")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                text: qsTr("Choose a section to customize.")
                color: Theme.secondaryColor
                font.pixelSize: Theme.fontSizeExtraSmall
                wrapMode: Text.Wrap
            }

            SectionHeader {
                text: qsTr("Easy to read")
            }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * x
                text: qsTr("Larger text, a bold clock, nothing see-through, all in one strong colour. Pick the colour that stands out most on your wallpaper. Your own settings are kept: pull down and choose \"Undo easy to read\" to bring them back.")
                color: Theme.secondaryHighlightColor
                font.pixelSize: Theme.fontSizeExtraSmall
                wrapMode: Text.Wrap
            }

            Item {
                width: parent.width
                height: Theme.paddingMedium
            }

            ButtonLayout {
                Button {
                    text: qsTr("White text")
                    onClicked: page.applyEasyToRead("#ffffff")
                }
                Button {
                    text: qsTr("Black text")
                    onClicked: page.applyEasyToRead("#000000")
                }
                Button {
                    text: qsTr("Yellow text")
                    onClicked: page.applyEasyToRead("#ffe600")
                }
            }

            SectionHeader {
                text: qsTr("Sections")
            }

            SectionButton {
                width: parent.width
                text: qsTr("Everything")
                onClicked: pageStack.push(Qt.resolvedUrl("OverallPage.qml"), {
                    scaleConfig: overallScale,
                    opacityConfig: overallOpacity,
                    colorModeConfig: overallColorMode,
                    customColorConfig: overallCustomColor,
                    alignmentConfig: overallAlignment,
                    verticalOffsetConfig: overallVerticalOffset,
                    horizontalOffsetConfig: overallHorizontalOffset
                })
            }

            SectionButton {
                width: parent.width
                text: qsTr("Clock")
                onClicked: pageStack.push(Qt.resolvedUrl("ClockPage.qml"), {
                    visibleConfig: clockVisible,
                    secondsConfig: clockShowSeconds,
                    scaleConfig: clockScale,
                    opacityConfig: clockOpacity,
                    colorModeConfig: clockColorMode,
                    customColorConfig: clockCustomColor,
                    topMarginConfig: clockTopMargin,
                    horizontalOffsetConfig: clockHorizontalOffset,
                    fontFamilyConfig: clockFontFamily,
                    fontWeightConfig: clockFontWeight,
                    letterSpacingConfig: clockLetterSpacing
                })
            }

            SectionButton {
                width: parent.width
                text: qsTr("Day of the week")
                onClicked: pageStack.push(Qt.resolvedUrl("WeekdayPage.qml"), {
                    visibleConfig: weekdayVisible,
                    scaleConfig: weekdayScale,
                    opacityConfig: weekdayOpacity,
                    colorModeConfig: weekdayColorMode,
                    customColorConfig: weekdayCustomColor,
                    topMarginConfig: weekdayTopMargin
                })
            }

            SectionButton {
                width: parent.width
                text: qsTr("Date")
                onClicked: pageStack.push(Qt.resolvedUrl("DatePage.qml"), {
                    visibleConfig: dateVisible,
                    scaleConfig: dateScale,
                    opacityConfig: dateOpacity,
                    colorModeConfig: dateColorMode,
                    customColorConfig: dateCustomColor,
                    topMarginConfig: dateTopMargin
                })
            }

            SectionButton {
                width: parent.width
                text: qsTr("Weather")
                onClicked: pageStack.push(Qt.resolvedUrl("WeatherPage.qml"), {
                    visibleConfig: weatherVisible,
                    scaleConfig: weatherScale,
                    opacityConfig: weatherOpacity,
                    colorModeConfig: weatherColorMode,
                    customColorConfig: weatherCustomColor,
                    topMarginConfig: weatherTopMargin
                })
            }

            SectionButton {
                width: parent.width
                text: qsTr("Emergency text")
                onClicked: pageStack.push(Qt.resolvedUrl("EmergencyPage.qml"), {
                    visibleConfig: emergencyVisible,
                    textConfig: emergencyText,
                    scaleConfig: emergencyScale,
                    opacityConfig: emergencyOpacity,
                    colorModeConfig: emergencyColorMode,
                    customColorConfig: emergencyCustomColor,
                    alignmentConfig: emergencyAlignment,
                    horizontalOffsetConfig: emergencyHorizontalOffset,
                    verticalOffsetConfig: emergencyVerticalOffset
                })
            }
        }
    }
}
