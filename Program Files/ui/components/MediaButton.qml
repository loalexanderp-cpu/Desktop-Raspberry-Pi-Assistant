import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
Tap {
    required property var flow
    property string mediaAction: "toggle"
    text: mediaAction === "previous" ? "⏮" : mediaAction === "next" ? "⏭" : (flow.sp.live ? flow.sp.playing : flow.playing) ? "Ⅱ" : "▶"
    Accessible.name: mediaAction === "toggle" ? ((flow.sp.live ? flow.sp.playing : flow.playing) ? "Pause" : "Play") : mediaAction
    enabled: !flow.sp.live || !flow.sp.commandPending
    opacity: enabled ? 1 : 0.55
    font.pixelSize: 27
    implicitWidth: 70
    onClicked: {
        if(flow.sp.live) spotify.command(mediaAction,0);
        else if(mediaAction === "toggle") flow.playing=!flow.playing;
        else flow.nextTrack(mediaAction === "next" ? 1 : -1)
    }
}
