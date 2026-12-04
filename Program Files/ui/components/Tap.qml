import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
Button {
    id: tapButton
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
        radius: 16;
        gradient: Gradient {
            GradientStop { position: 0; color: tapButton.down ? "#70ffffff" : "#42ffffff" }
            GradientStop { position: 1; color: "#18ffffff" }
        }
        border.width: 1;
        border.color: "#55ffffff"
    }
}
