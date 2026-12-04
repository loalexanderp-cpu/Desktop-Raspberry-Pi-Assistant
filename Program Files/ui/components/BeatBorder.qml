import QtQuick

Item {
    id: effect
    required property var root
    enabled: false
    visible: root.beatBorder && !root.night && root.sp.live && root.sp.playing
    property real strength: 0
    property int previousBeat: -1
    property real previousPosition: -1
    property real hue: 0.58
    property var lightPalette: root.visualData.track === root.visualTrack ? (root.visualData.palette || []) : []
    property color ink: root.lightColor === "Rainbow" ? Qt.hsva(hue, .72, 1, 1) : root.lightColor === "Album" && lightPalette.length === 4 ? lightPalette[3] : root.accent
    Behavior on ink { ColorAnimation { duration: 115 } }
    property real energy: localCapture ? beatDetector.glow : 0
    property real bass: Math.min(1, energy * (0.4 + root.bassSensitivity / 65))
    property real drop: localCapture && root.bassDrops ? beatDetector.drop : 0
    property real brightness: Math.min(1, (root.lightIntensity / 100) * (localCapture ? (.025 + .40*bass + strength*(.12 + (root.lightMode === "Rave" ? 1.05 : .65)*bass) + .55*drop) : (.035 + .85*strength)))
    Behavior on energy { NumberAnimation { duration: 30 } }
    function flash() { if (root.lightColor === "Rainbow") hue = (hue + .137) % 1; pulse.restart() }
    function hasBeats() { return root.visualData.track === root.visualTrack && (root.visualData.beats || []).length > 0 }
    property bool localCapture: visible && !hasBeats() && root.manualBpm === 0
    onLocalCaptureChanged: beatDetector.setEnabled(localCapture)
    Component.onCompleted: { beatDetector.setOffset(root.beatOffset); beatDetector.setEnabled(localCapture) }
    Connections { target: effect.root; function onBeatOffsetChanged() { beatDetector.setOffset(effect.root.beatOffset) } }
    Connections { target: beatDetector; function onBeat() { if (effect.localCapture) effect.flash() } }
    onVisibleChanged: { pulse.stop(); previousBeat = -1; previousPosition = -1; strength = 0 }
    Timer {
        interval: 25
        repeat: true
        running: effect.visible
        onTriggered: {
            var position = effect.root.livePosition
            var beats = effect.root.visualData.track === effect.root.visualTrack ? (effect.root.visualData.beats || []) : []
            var index = -1
            if (beats.length) {
                var lo = 0, hi = beats.length
                while (lo < hi) {
                    var mid = Math.floor((lo + hi) / 2)
                    if (beats[mid] <= position) lo = mid + 1
                    else hi = mid
                }
                index = lo - 1
            } else if (effect.root.manualBpm > 0) {
                index = Math.floor(position * effect.root.manualBpm / 60000)
            }
            if (index >= 0 && index !== effect.previousBeat && effect.previousPosition >= 0 && Math.abs(position - effect.previousPosition) < 500) {
                effect.flash()
            }
            effect.previousBeat = index
            effect.previousPosition = position
        }
    }
    SequentialAnimation {
        id: pulse
        NumberAnimation { target: effect; property: "strength"; to: 1.0; duration: 0 }
        NumberAnimation { target: effect; property: "strength"; to: 0; duration: effect.root.lightMode === "Rave" ? 155 : 190; easing.type: Easing.OutQuad }
    }
    Repeater {
        model: 4
        Rectangle {
            required property int index
            anchors.fill: parent
            anchors.margins: index * 2
            radius: 14
            color: "transparent"
            border.width: (effect.root.lightMode === "Rave" ? 4 : 2) + 5 * effect.bass * effect.root.dynamicGlow / 100
            border.color: effect.ink
            opacity: effect.brightness * Math.max(0, 1 - index * (0.30 - .15 * effect.bass * effect.root.dynamicGlow / 100))
        }
    }
}
