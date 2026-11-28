// RecordPanel.qml -- the running screen recording, in the grown notch (hover its LED next to the clock):
//   what is recorded, how long, where it is saved, and Stop (Recorder.qml; ~/.local/lib/udiksa/record).
import QtQuick
import Quickshell

Item {
    id: root
    property real tick: Date.now()
    Timer { interval: 1000; repeat: true; running: Recorder.on; triggeredOnStart: true; onTriggered: root.tick = Date.now() }
    readonly property int secs: Math.max(0, Math.floor((tick - Recorder.since) / 1000))

    Card {
        anchors.fill: parent
        anchors.margins: 16; anchors.leftMargin: 22; anchors.rightMargin: 22
        spacing: 6
        Repeater {
            model: [
                ["Recording", Recorder.on ? (Recorder.labels[Recorder.mode] || Recorder.mode) : "—"],
                ["Time", Recorder.on ? Math.floor(root.secs / 60) + ":" + String(root.secs % 60).padStart(2, "0") : "—"],
                ["Saved to", "Videos/Recordings"]
            ]
            delegate: Row {
                required property var modelData
                width: parent.width
                Text { width: parent.width / 2; text: modelData[0]; color: Theme.muted; font.family: Theme.font; font.pixelSize: 12 }
                Text { width: parent.width / 2; horizontalAlignment: Text.AlignRight; elide: Text.ElideRight; text: modelData[1]
                       color: Theme.text; font.family: Theme.font; font.pixelSize: 12; font.bold: true }
            }
        }
        SetButton {
            visible: Recorder.on
            text: "Stop recording"; icon: "󰓛"; accent: true
            onClicked: Recorder.stop()
        }
    }
}
