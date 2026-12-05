pragma ComponentBehavior: Bound
import QtQuick
import Quickshell
import Quickshell.Io
import qs.Commons as Commons
import Qt.labs.folderlistmodel
import "Model.js" as Model

Item {
    id: root
    property var shell: null
    property var manifest: null
    property var photoState: Model.defaults()
    property bool ready: false
    property string saveError: ""
    readonly property color themeBackground: Commons.Color.background
    readonly property color themeForeground: Commons.Color.foreground
    readonly property color themeAccent: Commons.Color.accent
    function frameColor(style) { return style.adaptive ? themeBackground : style.color }
    function rimColor(style) { return style.adaptive ? themeAccent : style.rim }
    function frameFill(style) {
        var col=frameColor(style)
        // Static styles are strings; convert via the typed palette or Qt.colorEqual is unnecessary.
        if(!style.glass) return col
        return Qt.rgba(themeBackground.r, themeBackground.g, themeBackground.b, photoState.frameOpacity/100)
    }
    property int index: 0
    property int folderRevision: 0
    property string systemLanguage: Qt.locale().name
    readonly property string activeLanguage: Model.activeLanguage(photoState.language, systemLanguage)
    function t(deText, enText) { return Model.translate(activeLanguage, deText, enText) }
    readonly property var screens: Quickshell.screens
    readonly property var chosenScreen: {
        for (let i=0; i<screens.length; i++) if (screens[i].name===photoState.screen) return screens[i]
        return screens.length ? screens[0] : null
    }
    readonly property var screenNames: [""].concat(screens.map(function(s){return s.name}))
    readonly property int photoCount: photoState.folder ? Math.min(500,folderModel.count) : photoState.files.length
    readonly property url source: {
        var revision = folderRevision
        if (!photoCount) return Qt.resolvedUrl("sample.svg")
        var n = ((index % photoCount) + photoCount) % photoCount
        return photoState.folder ? folderModel.get(n,"fileUrl") : photoState.files[n]
    }
    function update(values) {
        if (!ready) return
        photoState = Model.normalize(Object.assign({},photoState,values))
        saveTimer.restart()
    }
    function photos(urls) {
        var result=[]
        for (let i=0; i<urls.length && i<500; i++) {
            const u=String(urls[i]); if(Model.localUrl(u)) result.push(u)
        }
        if(!result.length) return
        index=0; update({files:result,folder:"",shown:true})
    }
    function folder(url) {
        var u=String(url); if(!Model.localUrl(u)) return
        index=0; update({folder:u,files:[],shown:true})
    }
    function step(delta) { if(photoCount>0) index=((index+delta)%photoCount+photoCount)%photoCount }
    function openSettings() { settingsWindow.show(); settingsWindow.raise(); settingsWindow.requestActivate() }
    function finishLoad() {
        if(ready) return
        ready=true
    }
    FileView {
        id: languageFile
        path: Quickshell.env("HOME") + "/.config/omarchy/language"
        printErrors: false
        watchChanges: true
        onFileChanged: reload()
        onLoaded: { var lang=text().trim(); if(lang) root.systemLanguage=lang }
    }
    FileView {
        id: configFile
        path: Quickshell.env("HOME") + "/.config/omarchy/picframe.json"
        atomicWrites: true
        printErrors: false
        onLoaded: {
            if(root.ready) return
            try { root.photoState=Model.normalize(JSON.parse(text())) }
            catch(e) { root.saveError="invalid" }
            root.finishLoad()
        }
        onLoadFailed: root.finishLoad()
        onSaveFailed: root.saveError="write"
        onSaved: root.saveError=""
    }
    Timer { id: saveTimer; interval: 180; repeat: false; onTriggered: configFile.setText(JSON.stringify(root.photoState,null,2)+"\n") }
    // Instantiate the typed model directly; Loader.item is only typed as QObject.
    FolderListModel {
        id: folderModel
        folder: root.photoState.folder || Qt.resolvedUrl(".")
        nameFilters: ["*.jpg","*.jpeg","*.png","*.webp","*.bmp","*.JPG","*.JPEG","*.PNG","*.WEBP","*.BMP"]
        showDirs: false
        showFiles: root.photoState.folder !== ""
        showHidden: false
        sortField: FolderListModel.Name
        onStatusChanged: root.folderRevision++
        onCountChanged: root.folderRevision++
    }
    Timer {
        interval: root.photoState.interval*1000
        repeat: true
        running: root.ready && root.photoState.shown && root.photoState.slideshow && root.photoCount>1
        onTriggered: root.step(1)
    }
    IpcHandler {
        target: "io.github.valentinouk.picframe"
        function settings(): void { root.openSettings() }
        function toggle(): void { root.update({shown:!root.photoState.shown}) }
        function next(): void { root.step(1) }
        function previous(): void { root.step(-1) }
    }
    DesktopFrame { controller: root }
    SettingsWindow { id: settingsWindow; controller: root }
}
