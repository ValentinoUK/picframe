pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Dialogs
import QtQuick.Window
import "Model.js" as Model

Window {
    id: win
    required property var controller
    readonly property var c: controller
    title: "PicFrame · " + win.c.t("Einstellungen","Settings")
    width: 660; height: 780
    minimumWidth: 430; minimumHeight: 420
    visible: false
    property bool aboutExpanded: false
    flags: Qt.Dialog
    color: win.c.themeBackground
    FileDialog {
        id: filesDialog
        title: win.c.t("Fotos auswählen","Choose photos")
        fileMode: FileDialog.OpenFiles
        nameFilters: [win.c.t("Bilder","Images")+" (*.jpg *.jpeg *.png *.webp *.bmp *.JPG *.JPEG *.PNG *.WEBP *.BMP)"]
        onAccepted: win.c.photos(selectedFiles)
    }
    FolderDialog {
        id: folderDialog
        title: win.c.t("Fotoordner auswählen","Choose a photo folder")
        onAccepted: win.c.folder(selectedFolder)
    }
    ScrollView {
        id: scroll
        anchors.fill: parent; anchors.margins: 20
        clip: true
        contentWidth: availableWidth
        ColumnLayout {
            width: scroll.availableWidth
            spacing: 12
            Label { text:"PicFrame"; color:win.c.themeForeground; font.pixelSize:28; font.bold:true }
            Label { text:win.c.t("Deine Bilder. Dein Desktop.","Your photos. Your desktop."); color:win.c.themeForeground; font.pixelSize:14 }
            Label { text:win.c.t("Schnellposition des Fotorahmens", "Quick frame position"); color:win.c.themeForeground; font.bold:true; font.pixelSize:19 }
            Label { Layout.fillWidth:true; wrapMode:Text.WordWrap; color:win.c.themeForeground; text:win.c.t("Wähle die Position auf dem ausgewählten Monitor. Der Rahmen wird eingeblendet.", "Choose a position on the selected monitor. The frame will be shown.") }
            GridLayout {
                Layout.fillWidth:true; columns:3
                Repeater {
                    model: [win.c.t("Oben links","Top left"),win.c.t("Oben Mitte","Top centre"),win.c.t("Oben rechts","Top right"),win.c.t("Mitte links","Middle left"),win.c.t("Zentriert","Centred"),win.c.t("Mitte rechts","Middle right"),win.c.t("Unten links","Bottom left"),win.c.t("Unten Mitte","Bottom centre"),win.c.t("Unten rechts","Bottom right")]
                    delegate: Button {
                        required property int index
                        required property string modelData
                        Layout.fillWidth:true
                        text:modelData
                        onClicked:win.c.update(Model.anchorPosition(Math.floor(index/3),index%3))
                    }
                }
            }
            Button {
                text: win.aboutExpanded ? win.c.t("Über PicFrame ausblenden", "Hide About PicFrame") : win.c.t("Über PicFrame", "About PicFrame")
                onClicked: win.aboutExpanded = !win.aboutExpanded
            }
            Rectangle {
                visible: win.aboutExpanded
                Layout.fillWidth: true
                implicitHeight: aboutContent.implicitHeight + 32
                radius: 12
                color: Qt.rgba(win.c.themeForeground.r, win.c.themeForeground.g, win.c.themeForeground.b, 0.06)
                border.color: Qt.rgba(win.c.themeForeground.r, win.c.themeForeground.g, win.c.themeForeground.b, 0.18)
                ColumnLayout {
                    id: aboutContent
                    anchors.left: parent.left
                    anchors.right: parent.right
                    anchors.top: parent.top
                    anchors.margins: 16
                    spacing: 12
                    Label {
                        Layout.fillWidth: true
                        text: win.c.t("Die Idee hinter PicFrame", "The idea behind PicFrame")
                        font.pixelSize: 19; font.bold: true
                        color: win.c.themeForeground
                        wrapMode: Text.WordWrap
                    }
                    Label {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        textFormat: Text.PlainText
                        color: win.c.themeForeground
                        text: win.c.t("Schon immer begeistern mich Computer, Fotografie und die Freiheit, selbst etwas zu gestalten. Als ich Omarchy entdeckte, fehlte mir eine kleine, aber wesentliche Sache: ein Platz für die Fotos, die uns am Herzen liegen.", "I have always loved computers, photography and the freedom to create. When I discovered Omarchy, I felt one small but meaningful thing was missing: a place for the photographs we hold dear.")
                    }
                    Label {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        textFormat: Text.PlainText
                        color: win.c.themeForeground
                        text: win.c.t("Hinter jedem Bildschirm steckt ein Mensch mit einer Geschichte und Erinnerungen. Manchmal genügt ein einziges Foto, um uns einem Menschen näherzubringen, den wir vermissen, einem geliebten Ort oder einem Augenblick, den wir nicht vergessen möchten.", "Behind every screen is a person with a story and memories. Sometimes a single photograph brings us closer to someone we miss, a place we love or a moment we never want to forget.")
                    }
                    Label {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        textFormat: Text.PlainText
                        color: win.c.themeForeground
                        text: win.c.t("So entstand PicFrame. Auch Technik darf ein Herz haben. Dieses kleine Open-Source-Projekt möchte ich kostenlos mit der Gemeinschaft teilen, damit jeder seinen Erinnerungen einen Platz auf dem Desktop geben kann.", "That is how PicFrame came to be. Technology can have a heart, too. I want to share this little open-source project freely with the community, so everyone can give their memories a place on their desktop.")
                    }
                    Label {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        textFormat: Text.PlainText
                        color: win.c.themeForeground
                        text: win.c.t("Euer Anjo ❤️", "Yours, Anjo ❤️")
                        font.bold: true
                        font.italic: true
                    }
                    Label {
                        Layout.fillWidth: true
                        wrapMode: Text.WordWrap
                        color: win.c.themeForeground
                        text: "PicFrame 0.3.3 · MIT · " + win.c.t("Kostenlos und quelloffen", "Free and open source")
                        font.pixelSize: 12
                    }
                }
            }
            RowLayout {
                Layout.fillWidth:true
                Button { text:win.c.t("Fotos wählen","Choose photos"); onClicked:filesDialog.open() }
                Button { text:win.c.t("Ordner wählen","Choose folder"); onClicked:folderDialog.open() }
                Item { Layout.fillWidth:true }
                ComboBox {
                    model:[win.c.t("Systemsprache","System language"),"Deutsch","English","Français","Português (Brasil)","Español"]
                    currentIndex:Model.languages.indexOf(win.c.photoState.language)
                    onActivated: function(i){win.c.update({language:Model.languages[i]})}
                }
            }
            Label {
                Layout.fillWidth:true; wrapMode:Text.WrapAnywhere; textFormat:Text.PlainText; color:win.c.themeForeground
                text:win.c.photoState.folder ? win.c.t("Ordner: ","Folder: ")+win.c.photoState.folder : win.c.photoCount ? win.c.photoCount+win.c.t(" Fotos ausgewählt"," photos selected") : win.c.t("Beispielbild · Wähle deine eigenen Fotos.","Sample image · Choose your own photos.")
            }
            Label { text:win.c.t("Rahmen auswählen","Choose frame"); font.pixelSize:19; font.bold:true; color:win.c.themeForeground }
            GridLayout {
                Layout.fillWidth:true; columns:win.width<530?3:4; rowSpacing:9; columnSpacing:9
                Repeater {
                    model:Model.styles
                    delegate: ItemDelegate {
                        id: choice
                        required property var modelData
                        Layout.fillWidth:true; Layout.preferredHeight:105
                        padding:4
                        background: Rectangle { radius:8; color:Qt.rgba(win.c.themeForeground.r,win.c.themeForeground.g,win.c.themeForeground.b,choice.hovered?0.16:0.07); border.width:win.c.photoState.style===choice.modelData.id?2:1; border.color:win.c.photoState.style===choice.modelData.id?win.c.themeAccent:Qt.rgba(win.c.themeForeground.r,win.c.themeForeground.g,win.c.themeForeground.b,0.25) }
                        contentItem: ColumnLayout {
                            spacing:5
                            Rectangle {
                                Layout.alignment:Qt.AlignHCenter; Layout.preferredWidth:66; Layout.preferredHeight:65
                                radius:Math.min(choice.modelData.radius,10)
                                color:win.c.frameFill(choice.modelData); border.color:win.c.rimColor(choice.modelData); border.width:Math.max(1,choice.modelData.border/2)
                                Image { anchors.fill:parent; anchors.margins:Math.max(3,choice.modelData.pad/2); anchors.bottomMargin:Math.max(3,choice.modelData.pad/2)+choice.modelData.bottom/3; source:Qt.resolvedUrl("sample.svg"); fillMode:Image.PreserveAspectCrop; clip:true; sourceSize.width:100; sourceSize.height:100 }
                            }
                            Label { Layout.fillWidth:true; horizontalAlignment:Text.AlignHCenter; wrapMode:Text.WordWrap; font.pixelSize:11; color:win.c.themeForeground; text:win.c.t(choice.modelData.de,choice.modelData.en) }
                        }
                        onClicked:win.c.update({style:modelData.id})
                    }
                }
            }
            Label { text:win.c.t("Bild und Position","Image and position"); color:win.c.themeForeground; font.bold:true; font.pixelSize:19 }
            GridLayout {
                Layout.fillWidth:true; columns:2; columnSpacing:12; rowSpacing:5
                Label { text:win.c.t("Monitor","Monitor"); color:win.c.themeForeground }
                ComboBox { Layout.fillWidth:true; model:win.c.screenNames.map(function(n){return n||win.c.t("Automatisch","Automatic")}); currentIndex:Math.max(0,win.c.screenNames.indexOf(win.c.photoState.screen)); onActivated:function(i){win.c.update({screen:win.c.screenNames[i]})} }
                Label { text:win.c.t("Format","Aspect ratio"); color:win.c.themeForeground }
                ComboBox { Layout.fillWidth:true; model:[win.c.t("Hochformat","Portrait"),win.c.t("Quadrat","Square"),win.c.t("Querformat","Landscape")]; currentIndex:["portrait","square","landscape"].indexOf(win.c.photoState.shape); onActivated:function(i){win.c.update({shape:["portrait","square","landscape"][i]})} }
                Label { text:win.c.t("Bildanpassung","Image fit"); color:win.c.themeForeground }
                ComboBox { Layout.fillWidth:true; model:[win.c.t("Ausfüllen","Crop to fill"),win.c.t("Ganzes Bild","Fit entire photo")]; currentIndex:win.c.photoState.fit==="crop"?0:1; onActivated:function(i){win.c.update({fit:i===0?"crop":"fit"})} }
                Label { text:win.c.t("Automatische Bildschirmgröße","Automatic screen sizing"); color:win.c.themeForeground }
                CheckBox { checked:win.c.photoState.autoSize; text:win.c.t("An Bildschirm anpassen","Fit to screen"); palette.windowText:win.c.themeForeground; onToggled:win.c.update({autoSize:checked}) }
                Label { text:win.c.t("Größe","Size")+" · "+(win.c.photoState.autoSize?win.c.photoState.sizePercent+" %":win.c.photoState.width+" px"); color:win.c.themeForeground }
                Slider { Layout.fillWidth:true; from:win.c.photoState.autoSize?8:160; to:win.c.photoState.autoSize?45:900; stepSize:win.c.photoState.autoSize?1:10; value:win.c.photoState.autoSize?win.c.photoState.sizePercent:win.c.photoState.width; onMoved: { if(win.c.photoState.autoSize)win.c.update({sizePercent:Math.round(value)});else win.c.update({width:Math.round(value)}) } }
                Label { visible:Model.frameStyle(win.c.photoState.style).glass===true; text:win.c.t("Glas-Deckkraft","Glass opacity")+" · "+win.c.photoState.frameOpacity+" %"; color:win.c.themeForeground }
                Slider { visible:Model.frameStyle(win.c.photoState.style).glass===true; Layout.fillWidth:true; from:0; to:100; stepSize:5; value:win.c.photoState.frameOpacity; onMoved:win.c.update({frameOpacity:Math.round(value)}) }
                Label { text:win.c.t("Deckkraft","Opacity")+" · "+win.c.photoState.opacity+" %"; color:win.c.themeForeground }
                Slider { Layout.fillWidth:true; from:25; to:100; stepSize:5; value:win.c.photoState.opacity; onMoved:win.c.update({opacity:Math.round(value)}) }
                Label { text:win.c.t("Bildwechsel","Slide interval")+" · "+win.c.photoState.interval+" s"; color:win.c.themeForeground }
                Slider { Layout.fillWidth:true; from:5; to:600; stepSize:5; value:win.c.photoState.interval; onMoved:win.c.update({interval:Math.round(value)}) }
            }
            GridLayout {
                columns:2; Layout.fillWidth:true
                CheckBox { text:win.c.t("Schwarz-Weiß","Black & white"); checked:win.c.photoState.mono; onToggled:win.c.update({mono:checked}); palette.windowText:win.c.themeForeground }
                CheckBox { text:win.c.t("Diashow","Slideshow"); checked:win.c.photoState.slideshow; onToggled:win.c.update({slideshow:checked}); palette.windowText:win.c.themeForeground }
                CheckBox { text:win.c.t("Position sperren","Lock position"); checked:win.c.photoState.locked; onToggled:win.c.update({locked:checked}); palette.windowText:win.c.themeForeground }
                CheckBox { text:win.c.t("Rahmen anzeigen","Show frame"); checked:win.c.photoState.shown; onToggled:win.c.update({shown:checked}); palette.windowText:win.c.themeForeground }
            }
            RowLayout {
                Layout.fillWidth:true
                Button { text:win.c.t("Zurück","Previous"); enabled:win.c.photoCount>1; onClicked:win.c.step(-1) }
                Button { text:win.c.t("Weiter","Next"); enabled:win.c.photoCount>1; onClicked:win.c.step(1) }
                Button { text:win.c.t("Position zurücksetzen","Reset position"); onClicked:win.c.update({x:80,y:100,relativeX:50,relativeY:90}) }
                Item { Layout.fillWidth:true }
                Button { text:win.c.t("Schließen","Close"); onClicked:win.close() }
            }
            Label { Layout.fillWidth:true; color:win.c.themeForeground; wrapMode:Text.WordWrap; text:win.c.t("Tipp: Rahmen ziehen, mit dem Mausrad skalieren. Rechtsklick öffnet diese Einstellungen. Fotos werden nicht verändert oder hochgeladen.","Tip: drag the frame and resize with the mouse wheel. Right-click opens settings. Photos are never modified or uploaded.") }
            Label { visible:win.c.saveError!==""; color:"#ffb5a8"; Layout.fillWidth:true; wrapMode:Text.WordWrap; text:win.c.saveError==="invalid"?win.c.t("Ungültige Einstellungen. Änderungen speichern eine neue Konfiguration.","Invalid settings. Changes will save a new configuration."):win.c.t("Einstellungen konnten nicht gespeichert werden.","Could not save settings.") }
        }
    }
}
