import QtQuick
import QtQuick.Window
import QtQuick.Controls
import QtQuick.Layouts
import QtCore
Rectangle {
    required property var flow
    radius: 18;
    color: flow.night ? "#171c25" : flow.theme==="Ocean"?"#163344":"#1b252d"
}
