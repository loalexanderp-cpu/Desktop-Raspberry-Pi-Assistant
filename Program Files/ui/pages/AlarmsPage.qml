import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "../components"
Column {
    required property var root
    anchors.fill:parent;
    spacing:10;
    visible:root.page===3
    Row{
        spacing:20;
        Txt{
            text:"ALARMS";
            width:600;
            color:root.accent
        }
        Tap{
            text:"+ Add";
            onClicked:root.editAlarm(-1)
        }
    }
    Txt{
        visible:root.alarmModel.count===0;
        text:"No alarms yet. Tap + Add to create one.";
        color:"#a4b5c5"
    }
    ListView{
        width:752;
        height:280;
        clip:true;
        spacing:8;
        model:root.alarmModel;
        delegate:Tile {
            flow: root;
            required property int index;
            required property int hour;
            required property int minute;
            required property string label;
            required property int days;
            required property bool activeAlarm;
            width:752;
            height:78
            Row{
                anchors.verticalCenter:parent.verticalCenter;
                x:14;
                spacing:12;
                Column{
                    width:310;
                    Txt{
                        text:root.alarmText(hour,minute);
                        font.pixelSize:30
                    }
                    Txt{
                        text:label+" · "+root.repeatText(days);
                        font.pixelSize:16
                    }
                }
                Switch{
                    checked:activeAlarm;
                    onToggled:{
                        root.alarmModel.setProperty(index,"activeAlarm",checked);
                        root.saveAlarms()
                    }
                }
                Tap{
                    text:"Edit";
                    onClicked:root.editAlarm(index)
                }
                Tap{
                    text:"Remove";
                    onClicked:{
                        root.alarmModel.remove(index);
                        root.saveAlarms()
                    }
                }
            }
        }
    }
}
