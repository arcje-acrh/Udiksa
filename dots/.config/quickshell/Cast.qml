// Cast.qml -- singleton: casting the screen to a TV (~/.local/lib/udiksa/cast does the work).
// The script tells the shell when anything changes (`qs ipc call cast changed`); the shell then re-reads `udiksa cast
// status`. While the Cast panel is open (`scanning`) the TV list is re-read every 2 s.
// The notch (Notch.qml) shows a small dot by the date while casting or while any app shares the screen; the date panel
// (ClockPanel.qml) has a Cast tile; CastPanel.qml lists TVs and modes.
pragma Singleton
import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Services.Pipewire

Singleton {
    id: root
    readonly property string bin: Quickshell.env("HOME") + "/.local/lib/udiksa/cast"
    readonly property var modes: ["mirror", "extend", "second"]
    readonly property var modeLabels: ["Mirror", "Extend", "TV only"]
    property bool on: false
    property string tv: ""
    property string tvId: ""
    property string mode: "mirror"
    property real since: 0                     // ms epoch
    property var tvs: []
    property bool scanning: false
    property string busyId: ""                 // clicked, the script has not answered yet
    // any app is sharing the screen right now (Discord, Meet, OBS, a cast): the screen-share portal has a PipeWire
    // stream open only while it sends
    readonly property bool sharing: Pipewire.nodes.values.some(n => n.name === "xdg-desktop-portal-hyprland")

    function refresh() { if (!st.running) st.running = true }
    function start(id, m) { busyId = id; Quickshell.execDetached([bin, "start", id, m]) }
    function stop() { busyId = tvId; Quickshell.execDetached([bin, "stop"]) }
    function idle() { Quickshell.execDetached([bin, "idle"]) }   // stop TV discovery when nothing is casting

    Process {
        id: st
        running: true
        command: [root.bin, "status"]
        stdout: StdioCollector {
            onStreamFinished: {
                try {
                    const s = JSON.parse(text)
                    root.on = s.casting === true; root.tv = s.tv || ""; root.tvId = s.id || ""
                    if (s.mode) root.mode = s.mode
                    root.since = (s.since || 0) * 1000
                } catch (e) {}
            }
        }
    }
    Process {
        id: ls
        command: [root.bin, "list"]
        stdout: StdioCollector { onStreamFinished: { try { root.tvs = JSON.parse(text) } catch (e) {} } }
    }
    Timer { interval: 2000; repeat: true; running: root.scanning; triggeredOnStart: true; onTriggered: if (!ls.running) ls.running = true }

    IpcHandler {
        target: "cast"
        function changed(): void { root.busyId = ""; root.refresh() }
    }
}
