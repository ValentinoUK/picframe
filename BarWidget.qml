import QtQuick
import Quickshell
import qs.Ui

BarWidget {
    id: root
    moduleName: "io.github.valentinouk.picframe"
    implicitWidth: button.implicitWidth
    implicitHeight: button.implicitHeight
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
