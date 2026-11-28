import Quickshell
import Quickshell.Io
import QtQuick

import qs.config

Item {
    id: root
    property alias color: body.color
    property alias text: body.text
    property alias font: body.font
    property alias highlighted: body.highlighted

    signal clicked()

    implicitWidth: Appearance.containerSize.medium
    implicitHeight: Appearance.containerSize.small
    StyledButton {
        id: body
        anchors.fill: parent
        onClicked: root.clicked()
    }
}
