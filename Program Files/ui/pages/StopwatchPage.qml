import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "../components"
Column {
    required property var root
    anchors.fill:parent;
    spacing:8;
    visible:root.page===8
    Txt {
        text:"STOPWATCH";
        color:root.accent
    }
    Txt {
        text:root.stopwatchText(root.stopwatchElapsed);
        font.pixelSize:72;
        color:root.accent;
        anchors.horizontalCenter:parent.horizontalCenter
    }
    Row {
        spacing:12;
        anchors.horizontalCenter:parent.horizontalCenter
        Tap {
            width:220;
            text:root.stopwatchRunning?"Pause":root.stopwatchElapsed>0?"Resume":"Start";
            onClicked:root.toggleStopwatch()
        }
        Tap {
            width:220;
            text:"Lap";
            enabled:root.stopwatchRunning;
            opacity:enabled?1:0.45;
            onClicked:root.addLap()
        }
        Tap {
            width:220;
            text:"Reset";
            onClicked:root.resetStopwatch()
        }
    }
    Row {
        spacing:12;
        Txt {
            width:120;
            text:"Lap";
            color:"#a4b5c5";
            font.pixelSize:16
        }
        Txt {
            width:280;
            text:"Split";
            color:"#a4b5c5";
            font.pixelSize:16
        }
        Txt {
            text:"Total";
            color:"#a4b5c5";
            font.pixelSize:16
        }
    }
    ListView {
        width:752;
        height:140;
        clip:true;
        spacing:4;
        model:root.lapModel
        delegate:Tile {
            flow: root;
            required property int number;
            required property real split;
            required property real total;
            width:752;
            height:42
            Row {
                x:12;
                anchors.verticalCenter:parent.verticalCenter;
                spacing:12;
                Txt {
                    width:108;
                    text:"#"+number
                }
                Txt {
                    width:280;
                    text:root.stopwatchText(split)
                }
                Txt {
                    text:root.stopwatchText(total)
                }
            }
        }
        ScrollBar.vertical: ScrollBar {
        }
    }
}
