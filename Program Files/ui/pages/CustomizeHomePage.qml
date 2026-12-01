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
    visible:root.page===7
    Txt{
        text:"CUSTOMIZE HOME";
        color:root.accent
    }
    Row{
        spacing:12;
        Txt{
            text:"Clock style";
            width:150
        }
        Repeater{
            model:["Large","Bold","Compact"];
            Tap{
                required property string modelData;
                text:modelData;
                opacity:root.clockStyle===modelData?1:0.65;
                onClicked:root.clockStyle=modelData
            }
        }
    }
    Row{
        spacing:12;
        Txt{
            text:"Accent color";
            width:150
        }
        Repeater{
            model:["#9ce5c8","#83b9ff","#ffbd80","#e0aaff","#ffffff"];
            Tap{
                required property string modelData;
                width:60;
                text:"";
                background:Rectangle{
                    radius:12;
                    color:modelData;
                    border.width:root.accent===modelData?4:0;
                    border.color:"#ffffff"
                }
                onClicked:root.accent=modelData
            }
        }
    }
    Row{
        spacing:12;
        Tap{
            text:root.showDate?"Date: on":"Date: off";
            width:160;
            onClicked:root.showDate=!root.showDate
        }
        Tap{
            text:root.showRoom?"Room: on":"Room: off";
            width:160;
            onClicked:root.showRoom=!root.showRoom
        }
        Tap{
            text:root.showMusic?"Music: on":"Music: off";
            width:160;
            onClicked:root.showMusic=!root.showMusic
        }
    }
    Row{
        spacing:12;
        Tap{
            text:"Preview home";
            width:170;
            onClicked:root.page=0
        }
        Tap{
            text:"Back";
            onClicked:root.page=5
        }
    }
}
