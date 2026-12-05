import QtQuick
import Quickshell
import qs.Ui

BarWidget {
    id: root
    moduleName: "io.github.valentinouk.picframe"
    // A compact square slot keeps the icon centred on either vertical edge.
    // The native button continues to handle theme colours and interaction.
    readonly property real verticalSlot: Math.max(button.implicitWidth, button.implicitHeight)
    implicitWidth: root.vertical ? root.verticalSlot : button.implicitWidth
    implicitHeight: root.vertical ? root.verticalSlot : button.implicitHeight
    BarIconButton {
        id: button
        anchors.fill: parent
        bar: root.bar
        text: "▧"
        tooltipText: "PicFrame"
        onPressed: function(button) {
            Quickshell.execDetached(["omarchy-shell", "io.github.valentinouk.picframe", "settings"])
        }
    }
}
