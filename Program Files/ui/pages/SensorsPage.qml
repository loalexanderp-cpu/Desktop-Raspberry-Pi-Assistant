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
    visible:root.page===4
    Txt{
        text:"ENVIRONMENT  /  VIRTUAL SENSORS";
        color:root.accent
    }
    Grid {
        columns:2;
        spacing:12;
        Repeater {
            model:[{
                name:"Temperature",val:root.temp.toFixed(1)+" °C"
            },{
                name:"Humidity",val:Math.round(root.humidity)+" %"
            },{
                name:"Ambient light",val:Math.round(root.lux)+" lx"
            },{
                name:"Gas resistance",val:Math.round(root.gas)+" kΩ"
            }];
            Tile {
                flow: root;
                required property var modelData;
                width:370;
                height:125;
                Column{
                    anchors.centerIn:parent;
                    spacing:8;
                    Txt{
                        text:modelData.name;
                        color:"#a4b5c5"
                    }
                    Txt{
                        text:modelData.val;
                        font.pixelSize:36
                    }
                }
            }
        }
    }
    Txt{
        text:"BME688 gas resistance · not a CO₂ or calibrated air-quality reading.";
        font.pixelSize:15;
        color:"#a4b5c5"
    }
}
