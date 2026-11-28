// CastPanel.qml -- show the screen on a TV, in the grown notch (Cast.qml; ~/.local/lib/udiksa/cast).
//   left card: TVs nearby (Miracast, Chromecast); click = cast to it in the chosen mode, again = stop
//   right column: Mirror / Extend / TV only, what that mode does, and the running cast with Stop
// Looks for TVs only while open; closing it stops the search unless something is casting.
import QtQuick
import Quickshell

Item {
    id: root
    Component.onCompleted: Cast.scanning = true
    Component.onDestruction: { Cast.scanning = false; if (!Cast.on) Cast.idle() }

    property int pick: Math.max(0, Cast.modes.indexOf(Cast.mode))
    readonly property var about: [
        "This screen on the TV, as it is.",
        "The TV becomes an extra screen to the right: drag windows onto it.",
        "Everything moves to the TV; this screen goes dark until you stop."
    ]
    property real tick: Date.now()
    Timer { interval: 1000; repeat: true; running: Cast.on; triggeredOnStart: true; onTriggered: root.tick = Date.now() }
    readonly property int secs: Math.max(0, Math.floor((tick - Cast.since) / 1000))

    function go(tv) {
        if (Cast.on && Cast.tvId === tv.id) Cast.stop()
        else Cast.start(tv.id, Cast.modes[root.pick])
    }
    function note(tv) {
        if (Cast.busyId === tv.id) return "…"
        if (tv.state === "casting") return "casting · click to stop"
        if (tv.state === "connecting") return "connecting… accept on the TV"
        if (tv.state === "error") return "failed · click to retry"
        return tv.kind
    }

    Row {
        anchors.fill: parent
        anchors.margins: 16; anchors.leftMargin: 22; anchors.rightMargin: 22
        spacing: 14

        Card {
            id: tvCard
            width: (parent.width - parent.spacing) * 0.56; height: parent.height
            spacing: 2
            PanelTitle { title: "TVs nearby"; action: "looking ↻"; busy: true }
            ScrollList {
                id: tvList
                width: parent.width
                height: tvCard.height - 2 * tvCard.pad - 22 - 2
                model: Cast.tvs
                delegate: ListRow {
                    required property var modelData
                    width: ListView.view.width - ListView.view.rightMargin
                    icon: modelData.kind === "Chromecast" ? "󰄘" : "󰔂"
                    title: modelData.name
                    active: modelData.state === "casting" || (Cast.on && Cast.tvId === modelData.id)
                    note: root.note(modelData)
                    onClicked: root.go(modelData)
                }
                Text {
                    parent: tvList
                    visible: tvList.count === 0
                    anchors.centerIn: parent
                    horizontalAlignment: Text.AlignHCenter
                    text: "Looking for TVs…\nOn the TV, open screen mirroring"
                    color: Theme.muted; font.family: Theme.font; font.pixelSize: 12
                }
            }
        }

        Column {
            id: side
            width: (parent.width - parent.spacing) * 0.44; height: parent.height
            spacing: 8
            Seg {
                options: Cast.modeLabels
                current: root.pick
                onPicked: (i) => {
                    root.pick = i
                    if (Cast.on && Cast.modes[i] !== Cast.mode) Cast.start(Cast.tvId, Cast.modes[i])   // switch live
                }
            }
            Text {
                id: about
                width: parent.width; wrapMode: Text.WordWrap
                text: root.about[root.pick]
                color: Theme.muted; font.family: Theme.font; font.pixelSize: 11
            }
            Card {
                width: parent.width; height: side.height - y
                spacing: 6
                Row { width: parent.width; Text { width: parent.width / 2; text: "Casting"; color: Theme.muted; font.family: Theme.font; font.pixelSize: 12 }
                      Text { width: parent.width / 2; horizontalAlignment: Text.AlignRight; elide: Text.ElideRight; text: Cast.on ? Cast.tv : "—"; color: Cast.on ? Theme.coral : Theme.text; font.family: Theme.font; font.pixelSize: 12; font.bold: true } }
                Row { width: parent.width; Text { width: parent.width / 2; text: "Mode"; color: Theme.muted; font.family: Theme.font; font.pixelSize: 12 }
                      Text { width: parent.width / 2; horizontalAlignment: Text.AlignRight; text: Cast.on ? Cast.modeLabels[Math.max(0, Cast.modes.indexOf(Cast.mode))] : "—"; color: Theme.text; font.family: Theme.font; font.pixelSize: 12; font.bold: true } }
                Row { width: parent.width; Text { width: parent.width / 2; text: "Time"; color: Theme.muted; font.family: Theme.font; font.pixelSize: 12 }
                      Text { width: parent.width / 2; horizontalAlignment: Text.AlignRight; text: Cast.on ? Math.floor(root.secs / 60) + ":" + String(root.secs % 60).padStart(2, "0") : "—"; color: Theme.text; font.family: Theme.font; font.pixelSize: 12; font.bold: true } }
                SetButton {
                    visible: Cast.on
                    text: "Stop casting"; icon: "󰄘"; accent: true
                    onClicked: Cast.stop()
                }
            }
        }
    }
}
