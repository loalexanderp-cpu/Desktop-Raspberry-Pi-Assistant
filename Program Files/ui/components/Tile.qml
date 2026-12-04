import QtQuick
Rectangle {
    required property var flow
    radius: 24
    gradient: Gradient {
        GradientStop { position: 0; color: flow.night ? "#222a38" : "#46ffffff" }
        GradientStop { position: 0.5; color: flow.night ? "#18202b" : "#25ffffff" }
        GradientStop { position: 1; color: flow.night ? "#141923" : "#15ffffff" }
    }
    border.width: 1
    border.color: "#65ffffff"
}
