import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
Button {
    scale: down ? 0.96 : 1;
    Behavior on scale {
        NumberAnimation {
            duration: 100
        }
    }
    font.pixelSize: 18;
    implicitHeight: 50;
    implicitWidth: 100;
    contentItem: Text {
        text: parent.text;
        color: "#edf4fa";
        font: parent.font;
        horizontalAlignment: Text.AlignHCenter;
        verticalAlignment: Text.AlignVCenter
    }
    background: Rectangle {
        radius: 12;
        color: parent.down ? "#426d78" : "#293a43";
        border.width: 1;
        border.color: "#3a4c53"
    }
}
