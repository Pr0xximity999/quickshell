import Quickshell
import QtQuick
import Quickshell.Hyprland

import qs.config
import qs.components

Repeater {
    model: 10

    BarButton {
        required property int modelData
        property HyprlandWorkspace ws: Hyprland.workspaces.values.find(w => w.id == modelData + 1) ?? null

        highlighted: ws?.active ?? false
        visible: (ws?.active ?? false) || modelData < 3

        palette.buttonText: Appearance.color.black
        font.bold: true

        text: modelData + 1
        onClicked: Hyprland.dispatch(`hl.dsp.focus({workspace = ${modelData + 1}})`)
    }
}
