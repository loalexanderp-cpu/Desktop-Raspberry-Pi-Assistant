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
    visible:root.page===6
    Txt{
        text:"DEVELOPER / VIRTUAL SENSORS";
        color:root.accent
    }
    Repeater {
        model:[{
            name:"Temperature",min:0,max:45,val:root.temp
        },{
            name:"Humidity",min:0,max:100,val:root.humidity
        },{
            name:"Light",min:0,max:1000,val:root.lux
        },{
            name:"Gas kΩ",min:10,max:500,val:root.gas
        }];
        Row{
            required property var modelData;
            required property int index;
            spacing:12;
            Txt{
                text:modelData.name;
                width:150;
                font.pixelSize:17
            }
            Slider{
                width:450;
                height:44;
                from:modelData.min;
                to:modelData.max;
                value:modelData.val;
                onMoved:{
                    if(index===0)root.temp=value;
                    else if(index===1)root.humidity=value;
                    else if(index===2)root.lux=value;
                    else root.gas=value
                }
            }
            Txt{
                text:Math.round(modelData.val);
                font.pixelSize:17
            }
        }
    }
    Tap{
        text:"Back to settings";
        onClicked:root.page=5
    }
}
