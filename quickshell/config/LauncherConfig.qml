pragma Singleton

import QtQuick

Item {
    // Minimal config for launcher
    readonly property var appearance: QtObject {
        readonly property var anim: QtObject {
            readonly property var durations: QtObject {
                readonly property int small: 150
                readonly property int normal: 200
                readonly property int large: 250
                readonly property int extraLarge: 300
                readonly property int expressiveDefaultSpatial: 250
            }
            readonly property var curves: QtObject {
                // These can be defined as needed - using basic easing
                readonly property var expressiveDefaultSpatial: "easeInOutCubic"
                readonly property var emphasized: "easeOutCubic"
                readonly property var standardAccel: "easeInCubic"
                readonly property var standardDecel: "easeOutCubic"
            }
        }
        readonly property var padding: QtObject {
            readonly property int small: 8
            readonly property int normal: 12
            readonly property int large: 16
            readonly property int larger: 20
        }
        readonly property var spacing: QtObject {
            readonly property int small: 4
            readonly property int normal: 8
            readonly property int large: 12
        }
        readonly property var rounding: QtObject {
            readonly property int normal: 8
            readonly property int large: 12
            readonly property int full: 20
        }
        readonly property var font: QtObject {
            readonly property var size: QtObject {
                readonly property int normal: 12
                readonly property int larger: 14
                readonly property int large: 16
                readonly property int extraLarge: 18
            }
        }
    }
    
    readonly property var launcher: QtObject {
        readonly property bool enabled: true
        readonly property int maxShown: 7
        readonly property string actionPrefix: ">"
        readonly property bool vimKeybinds: false
        readonly property bool enableDangerousActions: false
        readonly property int dragThreshold: 50
        readonly property bool showOnHover: false
        readonly property var sizes: QtObject {
            readonly property int itemWidth: 300
            readonly property int itemHeight: 48
            readonly property int wallpaperHeight: 300
        }
        readonly property var useFuzzy: QtObject {
            readonly property bool apps: false
            readonly property bool actions: false
            readonly property bool schemes: false
            readonly property bool variants: false
            readonly property bool wallpapers: false
        }
        readonly property var hiddenApps: []
    }
    
    readonly property var border: QtObject {
        readonly property int thickness: 10
    }
}