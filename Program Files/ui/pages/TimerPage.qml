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
    visible:root.page===2
    Txt{
        text:"TIMER";
        color:root.accent
    }
    Txt{
        text:root.clockText(root.remaining);
        font.pixelSize:92;
        anchors.horizontalCenter:parent.horizontalCenter
    }
    Row {
        spacing:8;
        anchors.horizontalCenter:parent.horizontalCenter
        Repeater {
            model:[10,30,60,300,600];
            Tap {
                required property int modelData;
                width:132;
                text:"+"+(modelData<60?modelData+" sec":modelData/60+" min");
                onClicked:root.adjustTimer(modelData)
            }
        }
    }
    Row {
        spacing:8;
        anchors.horizontalCenter:parent.horizontalCenter
        Repeater {
            model:[10,30,60,300,600];
            Tap {
                required property int modelData;
                width:132;
                text:"−"+(modelData<60?modelData+" sec":modelData/60+" min");
                onClicked:root.adjustTimer(-modelData)
            }
        }
    }
    Row {
        spacing:12;
        anchors.horizontalCenter:parent.horizontalCenter
        Tap {
            text:"Start";
            width:220;
            enabled:!root.counting && root.remaining>0;
            opacity:enabled?1:0.45;
            onClicked:root.startTimer()
        }
        Tap {
            text:"Stop";
            width:220;
            onClicked:root.stopTimer()
        }
        Tap {
            text:"Pause";
            width:220;
            enabled:root.counting;
            opacity:enabled?1:0.45;
            onClicked:root.pauseTimer()
        }
    }
}
