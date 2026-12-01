import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "../components"
Column {
    required property var root
    anchors.fill:parent;
    spacing:12;
    visible:root.page===0
    Txt {
        visible:root.showDate;
        text:Qt.formatDate(root.now,"dddd, d MMMM");
        color:"#a4b5c5"
    }
    Txt {
        text:root.timeText(root.now);
        font.pixelSize:root.clockStyle==="Compact"?72:108;
        font.weight:root.clockStyle==="Bold"?Font.Bold:Font.Light;
        color:root.accent;
        anchors.horizontalCenter:parent.horizontalCenter
    }
    Row {
        spacing:12;
        Tile {
            flow: root;
            visible:root.showRoom;
            width:root.showMusic?370:752;
            height:120;
            Column {
                anchors.centerIn:parent;
                spacing:8;
                Txt{
                    text:root.temp.toFixed(1)+" °C   ·   "+Math.round(root.humidity)+"% RH";
                    font.pixelSize:30
                }
                Txt{
                    text:"Room conditions";
                    color:"#a4b5c5"
                }
            }
        }
        Tile {
            flow: root;
            visible:root.showMusic;
            width:root.showRoom?370:752;
            height:120;
            Column{
                anchors.centerIn:parent;
                spacing:8;
                Txt{
                    text:root.sp.live?root.sp.title:root.tracks[root.track];
                    font.pixelSize:28;
                    width:340;
                    elide:Text.ElideRight
                }
                MediaButton {
                    flow: root;
                }
            }
        }
    }
}
