import QtQuick
Rectangle {
    width: visible ? 23 : 0
    height: 23
    radius: 4
    color: "#35ffffff"
    border.color: "#70ffffff"
    Text { anchors.centerIn: parent; text: "E"; color: "#edf4fa"; font.pixelSize: 15; font.bold: true }
}
