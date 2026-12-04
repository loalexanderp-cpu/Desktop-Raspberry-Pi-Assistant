import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
Tap {
    required property var flow
    property string mediaAction: "toggle"
    Accessible.name: mediaAction === "toggle" ? ((flow.sp.live ? flow.sp.playing : flow.playing) ? "Pause" : "Play") : mediaAction
    enabled: !flow.sp.live || !flow.sp.commandPending
    opacity: enabled ? 1 : 0.55
    text: ""
    contentItem: Item {
        Canvas {
            id: glyph
            anchors.centerIn: parent
            width: 28
            height: 28
            property string kind: mediaAction === "toggle" ? ((flow.sp.live ? flow.sp.playing : flow.playing) ? "pause" : "play") : mediaAction
            onKindChanged: requestPaint()
            onPaint: {
                var c = getContext("2d")
                c.clearRect(0,0,width,height)
                c.fillStyle = "#edf4fa"
                if (kind === "pause") { c.fillRect(7,4,5,20); c.fillRect(16,4,5,20); return; }
                var reverse = kind === "previous";
                c.beginPath()
                c.moveTo(reverse ? 22 : 7,4)
                c.lineTo(reverse ? 7 : 23,14)
                c.lineTo(reverse ? 22 : 7,24)
                c.closePath()
                c.fill()
                if (kind === "previous") c.fillRect(3,4,3,20);
                if (kind === "next") c.fillRect(24,4,3,20);
            }
        }
    }
    implicitWidth: 70
    onClicked: {
        if(flow.sp.live) spotify.command(mediaAction,0);
        else if(mediaAction === "toggle") flow.playing=!flow.playing;
        else flow.nextTrack(mediaAction === "next" ? 1 : -1)
    }
}
