import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
Tumbler {
    width: 120;
    height: 150;
    visibleItemCount: 3;
    wrap: true;
    delegate: Text {
        required property int index;
        text: ("0"+index).slice(-2);
        color: "#edf4fa";
        font.pixelSize: 36;
        opacity: Math.max(0.25,1-Math.abs(Tumbler.displacement)*0.45);
        horizontalAlignment: Text.AlignHCenter;
        verticalAlignment: Text.AlignVCenter
    }
}
