import QtQuick
import QtQuick.Controls
import "../components"

Item {
    required property var root
    anchors.fill: parent
    visible: root.page === 0

    // Keep the clock readable in both 12-hour and 24-hour modes.
    Item {
        x: 16
        y: 12
        width: root.showRoom ? 450 : 720
        height: root.showMusic ? 158 : 290
        Column {
            anchors.verticalCenter: parent.verticalCenter
            anchors.horizontalCenter: root.showRoom ? undefined : parent.horizontalCenter
            spacing: 4
            Txt {
                text: Qt.formatTime(root.now, root.use24 ? "HH:mm" : "h:mm")
                font.pixelSize: root.clockStyle === "Compact" ? 72 : 108
                font.weight: root.clockStyle === "Bold" ? Font.Bold : Font.Light
                color: "#f4f7ff"
            }
            Txt {
                visible: !root.use24
                text: Qt.formatTime(root.now, "AP")
                font.pixelSize: 16
                color: root.accent
            }
            Txt {
                visible: root.showDate
                text: Qt.formatDate(root.now, "dddd, d MMMM")
                font.pixelSize: 21
                color: "#c5cfdf"
            }
        }
    }
    Tile {
        flow: root
        visible: root.showRoom
        x: 480
        y: 15
        width: 264
        height: 155
        Txt { x: 20; y: 18; text: "ROOM CONDITIONS"; font.pixelSize: 14; color: "#c5cfdf" }
        Txt { x: 20; y: 47; text: root.temp.toFixed(1) + "°"; font.pixelSize: 39 }
        Txt { x: 145; y: 47; text: Math.round(root.humidity) + "%"; font.pixelSize: 39 }
        Txt { x: 20; y: 94; text: "Temperature"; font.pixelSize: 13; color: "#c5cfdf" }
        Txt { x: 145; y: 94; text: "Humidity"; font.pixelSize: 13; color: "#c5cfdf" }
        Txt { x: 20; y: 122; text: "Gas resistance · " + Math.round(root.gas) + " kΩ"; font.pixelSize: 13; color: root.accent }
    }
    Tile {
        flow: root
        visible: root.showMusic
        x: 8
        y: 192
        width: 736
        height: 128
        Rectangle {
            x: 16
            y: 16
            width: 96
            height: 96
            radius: 14
            color: "#43536c"
            Txt { anchors.centerIn: parent; text: "♫"; font.pixelSize: 42 }
            Image {
                anchors.fill: parent
                source: root.sp.live ? (root.sp.art || "") : ""
                asynchronous: true
                fillMode: Image.PreserveAspectFit
                visible: status === Image.Ready
            }
            MouseArea { anchors.fill: parent; onClicked: { root.showLyrics = false; root.page = 1 } }
        }
        Column {
            x: 132
            y: 16
            width: 330
            spacing: 4
            Txt { text: "NOW PLAYING"; font.pixelSize: 12; color: root.accent }
            Row { width: parent.width; spacing: 6
                ExplicitBadge { id: homeBadge; visible: root.sp.live && !!root.sp.explicit; anchors.verticalCenter: parent.verticalCenter }
                Txt { text: root.sp.live ? root.sp.title : root.tracks[root.track]; width: parent.width - (homeBadge.visible ? 29 : 0); elide: Text.ElideRight; font.pixelSize: 23; font.weight: Font.DemiBold }
            }
            Txt { text: root.sp.live ? root.sp.artist : "Flow demo · no audio"; width: parent.width; elide: Text.ElideRight; font.pixelSize: 16; color: "#c5cfdf" }
            Rectangle {
                width: parent.width
                height: 4
                radius: 2
                color: "#40ffffff"
                Rectangle {
                    height: parent.height
                    radius: 2
                    color: root.accent
                    width: parent.width * Math.max(0, Math.min(1, root.sp.live ? root.livePosition / Math.max(1, root.sp.duration || 1) : root.position / 180))
                }
            }
        }
        Row {
            x: 490
            anchors.verticalCenter: parent.verticalCenter
            spacing: 8
            MediaButton { flow: root; mediaAction: "previous"; width: 64; height: 56 }
            MediaButton { flow: root; width: 64; height: 56 }
            MediaButton { flow: root; mediaAction: "next"; width: 64; height: 56 }
        }
    }
}
