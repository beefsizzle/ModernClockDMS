import QtQuick
import qs.Common
import qs.Modules.Plugins

PluginSettings {
    id: root
    pluginId: "modernClock"

    ToggleSetting {
        settingKey: "showDay"
        label: "Show Day"
        description: "The large day name line"
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "showDate"
        label: "Show Date"
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "showTime"
        label: "Show Time"
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "use24Hour"
        label: "24-Hour Format"
        description: "Off matches the original plasmoid (12-hour with AM/PM)"
        defaultValue: false
    }

    ToggleSetting {
        settingKey: "showSeconds"
        label: "Show Seconds"
        description: "Updates the clock every second instead of every minute"
        defaultValue: false
    }

    ToggleSetting {
        settingKey: "uppercase"
        label: "Uppercase Text"
        description: "Required for Anurati, which has no lowercase glyphs"
        defaultValue: true
    }

    ToggleSetting {
        settingKey: "scaleWithWidget"
        label: "Scale With Widget Size"
        description: "Derive font sizes from the widget width using the original 72/19/19 proportions, ignoring the size sliders"
        defaultValue: false
    }

    ToggleSetting {
        settingKey: "useThemeColors"
        label: "Use DMS Theme Colors"
        description: "Use the shell's text color and ignore the color pickers below"
        defaultValue: false
    }

    ColorSetting {
        settingKey: "dayColor"
        label: "Day Color"
        defaultValue: "#FFFFFF"
    }

    ColorSetting {
        settingKey: "dateColor"
        label: "Date Color"
        defaultValue: "#FFFFFF"
    }

    ColorSetting {
        settingKey: "timeColor"
        label: "Time Color"
        defaultValue: "#FFFFFF"
    }

    StringSetting {
        settingKey: "separator"
        label: "Separator Character"
        description: "Drawn on both sides of the time"
        placeholder: "-"
        defaultValue: "-"
    }

    StringSetting {
        settingKey: "dateFormat"
        label: "Date Format"
        description: "Qt date format string, e.g. dd MMM yyyy"
        placeholder: "dd MMM yyyy"
        defaultValue: "dd MMM yyyy"
    }

    SelectionSetting {
        settingKey: "alignment"
        label: "Alignment"
        options: [
            {
                label: "Left",
                value: "left"
            },
            {
                label: "Center",
                value: "center"
            },
            {
                label: "Right",
                value: "right"
            }
        ]
        defaultValue: "center"
    }

    SliderSetting {
        settingKey: "dayFontSize"
        label: "Day Font Size"
        defaultValue: 72
        minimum: 8
        maximum: 200
        unit: "px"
    }

    SliderSetting {
        settingKey: "bodyFontSize"
        label: "Date & Time Font Size"
        defaultValue: 19
        minimum: 6
        maximum: 80
        unit: "px"
    }

    SliderSetting {
        settingKey: "dayLetterSpacing"
        label: "Day Letter Spacing"
        defaultValue: 17
        minimum: 0
        maximum: 60
        unit: "px"
    }

    SliderSetting {
        settingKey: "dateLetterSpacing"
        label: "Date Letter Spacing"
        defaultValue: 3
        minimum: 0
        maximum: 30
        unit: "px"
    }

    SliderSetting {
        settingKey: "timeLetterSpacing"
        label: "Time Letter Spacing"
        defaultValue: 3
        minimum: 0
        maximum: 30
        unit: "px"
    }

    SliderSetting {
        settingKey: "shadowStrength"
        label: "Drop Shadow Strength"
        description: "Keeps the text readable over a bright wallpaper"
        defaultValue: 60
        minimum: 0
        maximum: 100
        unit: "%"
    }

    SliderSetting {
        settingKey: "backgroundOpacity"
        label: "Background Opacity"
        description: "0 keeps the widget fully transparent, like the original"
        defaultValue: 0
        minimum: 0
        maximum: 100
        unit: "%"
    }
}
