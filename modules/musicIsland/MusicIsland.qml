pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Hyprland

import qs.config
import qs.components

Variants {
    model: Quickshell.screens

    Scope {
        id: root
        required property ShellScreen modelData

        PanelWindow {
            id: window

            implicitWidth: 950
            implicitHeight: 250
            exclusionMode: ExclusionMode.Ignore

            color: Appearance.color.transparent
            anchors.bottom: true
            margins.bottom: -height + 2

            anchors.right: true
            margins.right: screen.width / 8

            property bool focussed: false
            property int x_scroll: 0
            property int x: screen.width - screen.width / 8 - width
            property int y: screen.height - x_scroll - height + 5 // Positions are flipped somehow

            MouseArea {
                anchors.fill: parent

                onClicked: {
                    window.focussed = !window.focussed;

                    if (window.focussed) {
                        window.x_scroll = 0;
                    } else {
                        window.x_scroll = -window.height + 5;
                    }
                    Hyprland.dispatch(`hl.dsp.window.move({ window = "title:^kew -.*$", x = ${window.x}, y = ${window.y} })`);
                    Hyprland.dispatch(`hl.dsp.window.resize({ window = "title:^kew -.*$", x = ${window.width}, y = ${window.height} })`);
                }
            }
        }
    }
}
