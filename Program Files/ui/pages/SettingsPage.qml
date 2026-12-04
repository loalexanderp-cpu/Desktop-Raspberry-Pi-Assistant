import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
import "../components"
Column {
    required property var root
    anchors.fill:parent;
    spacing:6;
    visible:root.page===5
    Txt{
        text:"SETTINGS";
        color:root.accent
    }
    Row{
        spacing:12;
        Txt{
            text:"Clock format";
            width:150
        }
        Tap{
            text:root.use24?"24-hour":"12-hour";
            onClicked:root.use24=!root.use24
        }
        Txt{
            text:"Uses system time";
            font.pixelSize:16
        }
    }
    Row{
        spacing:12;
        Txt{
            text:"Appearance";
            width:150
        }
        Tap{
            text:root.theme;
            onClicked:root.theme=root.theme==="Dark"?"Ocean":"Dark"
        }
        Tap{
            text:root.night?"Night on":"Night off";
            onClicked:root.night=!root.night
        }
        Tap{
            text:"800 × 480";
            enabled:false
        }
    }
    Row{
        spacing:12;
        Txt{
            text:"Brightness";
            width:150
        }
        Slider{
            width:300;
            from:10;
            to:100;
            value:root.brightness;
            enabled:!root.autoBright;
            onMoved:root.brightness=value
        }
        Tap{
            text:root.autoBright?"Auto on":"Auto off";
            onClicked:root.autoBright=!root.autoBright
        }
    }
    Row{
        spacing:12;
        Txt{
            text:"Alarm sound";
            width:150
        }
        GlassComboBox{
            model:["Chime","Pulse","Soft","Aurora","Daybreak","Rainlight","Orbit"];
            currentIndex:Math.max(0,model.indexOf(root.sound));
            onActivated:root.sound=currentText;
            implicitHeight:50;
            width:160
        }
        Tap{
            text:"Preview";
            onClicked:audio.play(root.sound)
        }
        Tap{
            text:"Stop";
            onClicked:audio.stop()
        }
    }
    Row {
        spacing: 12
        Txt { text: "Censor lyrics"; width: 150 }
        Tap { text: root.censorLyrics ? "On" : "Off"; onClicked: root.censorLyrics = !root.censorLyrics }
        Txt { text: "Display only"; font.pixelSize: 16 }
    }
    Row{
        spacing:12;
        Tap{
            text:"Customize home";
            width:190;
            onClicked:root.page=7
        }
        Tap { text: "Sound devices"; width: 190; onClicked: root.page=9 }
        Tap{
            text:"Emulator tools";
            width:190;
            onClicked:root.page=6
        }
    }
}
