pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Wayland
import "Model.js" as Model

PanelWindow {
    id: desktop
    required property var controller
    readonly property var c: controller
    screen: desktop.c.chosenScreen
    visible: desktop.c.ready && desktop.c.photoState.shown && desktop.c.chosenScreen !== null
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.namespace: "picframe-desktop"
    WlrLayershell.layer: WlrLayer.Bottom
    WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
    anchors { top:true; bottom:true; left:true; right:true }
    mask: Region { item: frame }
    Item {
        id: frame
        readonly property var style: Model.frameStyle(desktop.c.photoState.style)
        property real dragX: -1
        property real dragY: -1
        width: Model.responsiveWidth(desktop.c.photoState, desktop.width, desktop.height, style)
        height: Math.max(1,(Math.max(0,width-style.pad*2))/Model.ratio(desktop.c.photoState.shape)+style.pad*2+style.bottom)
        x: Model.position(dragX>=0?dragX:desktop.c.photoState.x,dragX>=0?-1:desktop.c.photoState.relativeX,desktop.width-width)
        y: Model.position(dragY>=0?dragY:desktop.c.photoState.y,dragY>=0?-1:desktop.c.photoState.relativeY,desktop.height-height)
        opacity: desktop.c.photoState.opacity/100
        Rectangle {
            anchors.fill: parent
            radius: frame.style.radius
            color: desktop.c.frameFill(frame.style)
            border.color: desktop.c.rimColor(frame.style)
            border.width: frame.style.border
        }
        Rectangle {
            anchors.fill: parent
            anchors.margins: Math.max(1,frame.style.border+2)
            anchors.bottomMargin: Math.max(1,frame.style.border+2)+frame.style.bottom
            radius: Math.max(0,frame.style.radius-3)
            visible: !frame.style.glass
            color: frame.style.adaptive ? desktop.c.themeBackground : frame.style.mat
        }
        Rectangle {
            id: photoArea
            x: frame.style.pad; y: frame.style.pad
            width: Math.max(0,frame.width-frame.style.pad*2)
            height: Math.max(0,frame.height-frame.style.pad*2-frame.style.bottom)
            color: frame.style.glass ? "transparent" : frame.style.adaptive ? desktop.c.themeBackground : "#15181d"
            clip: true
            Image {
                id: photo
                anchors.fill: parent
                source: desktop.c.source
                fillMode: desktop.c.photoState.fit==='crop'?Image.PreserveAspectCrop:Image.PreserveAspectFit
                asynchronous: true
                cache: false
                autoTransform: true
                sourceSize.width: 1200
                sourceSize.height: 1200
                layer.enabled: desktop.c.photoState.mono && status===Image.Ready
                layer.effect: MultiEffect { saturation: -1.0 }
            }
            Text {
                anchors.centerIn: parent
                width: parent.width-20
                horizontalAlignment: Text.AlignHCenter
                wrapMode: Text.WordWrap
                color: "#e4e6eb"
                visible: photo.status===Image.Error
                text: desktop.c.t("Bild nicht lesbar", "Cannot read image")
            }
        }
        MouseArea {
            id: pointer
            anchors.fill: parent
            hoverEnabled: true
            acceptedButtons: Qt.LeftButton | Qt.RightButton
            cursorShape: desktop.c.photoState.locked ? Qt.ArrowCursor : Qt.OpenHandCursor
            property real offsetX: 0
            property real offsetY: 0
            property bool moving: false
            onPressed: function(mouse) {
                offsetX=mouse.x; offsetY=mouse.y; moving=false
            }
            onPositionChanged: function(mouse) {
                if(desktop.c.photoState.locked || !(pressedButtons & Qt.LeftButton)) return
                if(!moving && Math.abs(mouse.x-offsetX)+Math.abs(mouse.y-offsetY)<5) return
                moving=true
                frame.dragX=Math.max(0,Math.min(frame.x+mouse.x-offsetX,desktop.width-frame.width))
                frame.dragY=Math.max(0,Math.min(frame.y+mouse.y-offsetY,desktop.height-frame.height))
            }
            onReleased: function(mouse) {
                if(moving) desktop.c.update({x:Math.round(frame.x),y:Math.round(frame.y),
                    relativeX:Model.relativePosition(frame.x,desktop.width-frame.width),
                    relativeY:Model.relativePosition(frame.y,desktop.height-frame.height)})
                frame.dragX=-1; frame.dragY=-1
                if(mouse.button===Qt.RightButton) desktop.c.openSettings()
            }
            onCanceled: { frame.dragX=-1; frame.dragY=-1; moving=false }
            onDoubleClicked: function(mouse) { if(mouse.button===Qt.LeftButton && !moving) desktop.c.openSettings() }
            onWheel: function(wheel) {
                if(desktop.c.photoState.locked) {wheel.accepted=false;return}
                if(desktop.c.photoState.autoSize) desktop.c.update({sizePercent:desktop.c.photoState.sizePercent+(wheel.angleDelta.y>0?1:-1)})
                else desktop.c.update({width:Math.round(frame.width)+(wheel.angleDelta.y>0?20:-20)})
            }
        }
        Rectangle {
            anchors.top: parent.top; anchors.right: parent.right; anchors.margins: 6
            width: 30; height: 30; radius: 8; color: "#d91c2027"
            visible: pointer.containsMouse || gear.containsMouse
            Text { anchors.centerIn: parent; text:"⚙"; color:"white"; font.pixelSize:17 }
            MouseArea { id: gear; anchors.fill: parent; hoverEnabled:true; onClicked: desktop.c.openSettings() }
        }
    }
}
