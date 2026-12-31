import QtQuick 2.6
import Sailfish.Silica 1.0

Page {
    id: page

    property var visibleConfig
    property var secondsConfig
    property var scaleConfig
    property var opacityConfig
    property var colorModeConfig
    property var customColorConfig
    property var topMarginConfig
    property var horizontalOffsetConfig
    property var fontFamilyConfig
    property var fontWeightConfig
    property var letterSpacingConfig

    readonly property bool clockVisible: visibleConfig ? visibleConfig.value : true
    readonly property bool showSeconds: secondsConfig ? secondsConfig.value : false

    readonly property var fallbackClockFontFamilies: [
        "Sail Sans Pro",
        "Sail Sans Pro Light",
        "Source Sans Pro",
        "DejaVu Sans",
        "DejaVu Serif",
        "DejaVu Sans Mono",
        "Liberation Sans",
        "Liberation Serif",
        "Liberation Mono",
        "Umpush",
        "Amiri",
        "Symbola",
        "Noto Naskh Arabic",
        "WenQuanYi Zen Hei"
    ]

    readonly property var clockFontFamilies: {
        var families = []

        if (typeof Qt.fontFamilies === "function") {
            var installed = Qt.fontFamilies()
            for (var i = 0; i < installed.length; ++i) {
                var family = installed[i]
                if (family && families.indexOf(family) < 0) {
                    families.push(family)
                }
            }
        }

        if (families.length === 0) {
            families = fallbackClockFontFamilies.slice()
        }

        families.sort(function(a, b) {
            return a.localeCompare(b)
        })

        return families
    }

    readonly property var clockFontWeights: [
        { label: qsTr("Thin"), value: 0 },
        { label: qsTr("Extra Light"), value: 12 },
        { label: qsTr("Light"), value: 25 },
        { label: qsTr("Normal"), value: 50 },
        { label: qsTr("Medium"), value: 57 },
        { label: qsTr("Demi Bold"), value: 63 },
        { label: qsTr("Bold"), value: 75 },
        { label: qsTr("Extra Bold"), value: 81 },
        { label: qsTr("Black"), value: 87 }
    ]

    function clockFontIndex(family) {
        if (!family) {
            return 0
        }

        var index = clockFontFamilies.indexOf(family)
        return index >= 0 ? index + 1 : 0
    }

    function clockFontWeightIndex(weight) {
        for (var i = 0; i < clockFontWeights.length; ++i) {
            if (clockFontWeights[i].value === weight) {
                return i
            }
        }

        return 3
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
                title: qsTr("Clock")
            }

            TextSwitch {
                width: parent.width
                text: qsTr("Show clock")
                checked: page.clockVisible
                onCheckedChanged: {
                    if (page.visibleConfig) {
                        page.visibleConfig.value = checked
                    }
                }
            }

            TextSwitch {
                width: parent.width
                text: qsTr("Show seconds")
                enabled: page.clockVisible
                checked: page.showSeconds
                onCheckedChanged: {
                    if (page.secondsConfig) {
                        page.secondsConfig.value = checked
                    }
                }
            }

            ResetSlider {
                width: parent.width
                config: page.scaleConfig
                label: qsTr("Scale")
                percent: true
                minimumValue: 50
                maximumValue: 200
                stepSize: 5
                defaultValue: 100
                sliderEnabled: page.clockVisible
            }

            ResetSlider {
                width: parent.width
                config: page.opacityConfig
                label: qsTr("Opacity")
                percent: true
                minimumValue: 0
                maximumValue: 100
                stepSize: 5
                defaultValue: 100
                sliderEnabled: page.clockVisible
            }

            ColorSetting {
                width: parent.width
                modeConfig: page.colorModeConfig
                customColorConfig: page.customColorConfig
                settingEnabled: page.clockVisible
            }

            ComboBox {
                id: typefaceCombo

                width: parent.width
                label: qsTr("Typeface")
                enabled: page.clockVisible
                currentIndex: page.fontFamilyConfig
                              ? page.clockFontIndex(page.fontFamilyConfig.value)
                              : 0

                menu: ContextMenu {
                    MenuItem { text: qsTr("Default (system heading)") }
                    Repeater {
                        model: page.clockFontFamilies
                        MenuItem {
                            text: modelData
                            font.family: modelData
                        }
                    }
                }

                onCurrentIndexChanged: {
                    if (page.fontFamilyConfig) {
                        page.fontFamilyConfig.value = currentIndex === 0
                                ? ""
                                : page.clockFontFamilies[currentIndex - 1]
                    }
                }

                Connections {
                    target: page.fontFamilyConfig
                    onValueChanged: {
                        if (page.fontFamilyConfig) {
                            typefaceCombo.currentIndex = page.clockFontIndex(page.fontFamilyConfig.value)
                        }
                    }
                }
            }

            ComboBox {
                id: weightCombo

                width: parent.width
                label: qsTr("Font weight")
                enabled: page.clockVisible
                currentIndex: page.fontWeightConfig
                              ? page.clockFontWeightIndex(page.fontWeightConfig.value)
                              : 3

                menu: ContextMenu {
                    Repeater {
                        model: page.clockFontWeights
                        MenuItem {
                            text: modelData.label
                            font.weight: modelData.value
                        }
                    }
                }

                onCurrentIndexChanged: {
                    if (page.fontWeightConfig) {
                        page.fontWeightConfig.value = page.clockFontWeights[currentIndex].value
                    }
                }

                Connections {
                    target: page.fontWeightConfig
                    onValueChanged: {
                        if (page.fontWeightConfig) {
                            weightCombo.currentIndex = page.clockFontWeightIndex(page.fontWeightConfig.value)
                        }
                    }
                }
            }

            ResetSlider {
                width: parent.width
                config: page.letterSpacingConfig
                label: qsTr("Letter spacing")
                unit: "dp"
                minimumValue: -10
                maximumValue: 20
                stepSize: 1
                defaultValue: 0
                sliderEnabled: page.clockVisible
            }

            ResetSlider {
                width: parent.width
                config: page.horizontalOffsetConfig
                label: qsTr("Horizontal offset")
                unit: "dp"
                minimumValue: -50
                maximumValue: 50
                stepSize: 1
                defaultValue: 0
                sliderEnabled: page.clockVisible
            }

            ResetSlider {
                width: parent.width
                config: page.topMarginConfig
                label: qsTr("Top margin")
                unit: "dp"
                minimumValue: 0
                maximumValue: 300
                stepSize: 1
                defaultValue: 0
                sliderEnabled: page.clockVisible
            }
        }
    }
}
