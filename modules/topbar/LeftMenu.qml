import QtQuick
import Quickshell
import Quickshell.Io
import QtQuick.Layouts
import QtQml

import qs.config
import qs.components
import qs.widgets

RowLayout {
    id: root
    spacing: Appearance.padding.extra_small

    BarButton {
        color: Appearance.color.magenta
        text: "🌕"

        onClicked: sleepProc.running = true
        Process {
            id: sleepProc
            command: ["systemctl", "suspend"]
        }
    }

    BarButton {
        color: Appearance.color.red
        text: ""

        onClicked: lockProc.running = true
        Process {
            id: lockProc
            command: ["hyprlock"]
        }
    }

    BarButton {
        id: sunsetButton
        property bool isSunset: true
        property int temperature: 3000

        color: isSunset ? Appearance.color.yellow : Appearance.color.black
        text:  "☀️"

        onClicked: {
            sunsetButton.isSunset = !sunsetButton.isSunset;

            if (!sunsetButton.isSunset) {
                Quickshell.execDetached(["hyprctl", "hyprsunset", "identity"]);
            } else {
                Quickshell.execDetached(["hyprctl", "hyprsunset", "temperature", sunsetButton.temperature]);
            }
        }
    }

    WorkspaceList{}
}
